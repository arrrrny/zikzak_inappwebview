The Linux desktop target of this monorepo does not embed a GTK widget. It runs **WPE WebKit** — the WebKit port built for embedded and offscreen use — renders pages into buffers that WPE hands over as either DMA-BUF or shared-memory frames, and shows the result inside Flutter as a **texture**. Everything else in the plugin (input translation, HiDPI scale, IME, popups, context menus, cookies, proxy, content blockers) is a C++ layer that maps the Dart platform interface onto the `wpe/webkit.h` C API. This page documents that native layer: how the plugin selects a WPE backend at compile time, how a frame travels from the WPE web process to a Flutter texture, what the headless WPEPlatform backend actually initializes, and which invariants the code enforces to keep the visible view from going blank.

The scope is `zikzak_inappwebview_linux` — the endorsed Linux implementation package — from its `linux/` C++ tree to its Dart-side platform registration. Toolchain prerequisites and the WPE source build live in [Platform Requirements and SDK Floor (Android, iOS, macOS, Windows, Linux, Web)](4-platform-requirements-and-sdk-floor-android-ios-macos-windows-linux-web); the federated wiring that makes this package the Linux default is in [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default-package-pluginclass-and-dartpluginclass).

## The Layer Cake: From Dart Widget to WPE Web Process

WPE's architectural premise is that the port ships **no widget hierarchy**. Instead of a `GtkWidget` you embed, WPE gives you a `WPEView` whose frames you export yourself. That single design decision dictates the whole shape of this plugin: a Flutter **texture** stands in for the missing widget, a `WPEDisplayHeadless` stands in for the missing display server connection, and a per-frame callback stands in for the missing paint event.

```mermaid
flowchart TB
    subgraph Dart["Dart (zikzak_inappwebview_linux/lib)"]
        A["LinuxInAppWebViewPlatform<br/>InAppWebViewPlatform impl"]
        B["LinuxInAppWebViewController"]
        C["CustomPlatformViewController<br/>Texture Widget + input"]
    end
    subgraph Channels["Method / Event channels"]
        D["wtf.zikzak/zikzak_inappwebview_*<br/>wtf.zikzak/custom_platform_view_&lt;id&gt;"]
    end
    subgraph Native["Native C++ (linux/)"]
        E["ZikzakInappwebviewLinuxPlugin (GObject)<br/>owns 8 managers"]
        F["InAppWebViewManager<br/>createInAppWebView -> texture id"]
        G["CustomPlatformView<br/>FlTextureRegistrar"]
        H["InAppWebView<br/>WebKitWebView + WPEView"]
        I["InAppWebViewEGLTexture / InAppWebViewTexture"]
    end
    subgraph WPE["WPE WebKit (separate process tree)"]
        J["WPEDisplayHeadless"]
        K["WPEView + WPEToplevel"]
        L["WPEWebProcess / WPENetworkProcess / WPEGPUProcess"]
    end

    A --> B --> D
    C --> D
    D <--> E
    E --> F --> G
    G --> H
    G --> I
    H --> J --> K --> H
    K --> L
    I -->|"frame"| C
```

The GObject plugin object is deliberately thin: it holds the `FlPluginRegistrar*` and a `std::unique_ptr` per manager, and nothing else. `PluginInstance` is the C++ analogue of the Windows plugin's instance object — a **non-global service locator** that hands managers the registrar, messenger, texture registrar, cached `GtkWindow*` and `FlView*` without a file-scope variable. Managers are constructed in registration order and each one back-fills its raw pointer into the `PluginInstance`, so a manager can reach any sibling (for example the headless manager reaching `webViewEnvironment` to resolve a custom `WebKitWebContext`).

Sources: [zikzak_inappwebview_linux_plugin.cc](zikzak_inappwebview_linux/linux/zikzak_inappwebview_linux_plugin.cc#L28-L124), [plugin_instance.h](zikzak_inappwebview_linux/linux/plugin_instance.h#L19-L63)

A second design pressure is visible in the registration function: `ApplySoftwareRenderingIfNeeded()` runs **before** any WebKit object exists. WPE's web process is spawned by `libwpewebkit` and inherits the parent environment at spawn time, so setting `LIBGL_ALWAYS_SOFTWARE` one line later would have no effect on the process that actually renders. This ordering constraint is the reason the plugin performs GPU capability detection at plugin registration rather than at webview creation.

Sources: [zikzak_inappwebview_linux_plugin.cc](zikzak_inappwebview_linux/linux/zikzak_inappwebview_linux_plugin.cc#L78-L84), [utils/software_rendering.cc](zikzak_inappwebview_linux/linux/utils/software_rendering.cc#L181-L198)

## Backend Selection: WPEPlatform by Default, WPEBackend-FDO as Fallback

The plugin supports two mutually exclusive WPE backend APIs, distinguished by two preprocessor symbols and selected entirely by CMake. Understanding this split is essential because the two arms initialize the display, the view, and the frame-export path in structurally different ways — and neither arm is dead code.

| Dimension | `HAVE_WPE_PLATFORM` (default) | `HAVE_WPE_BACKEND_LEGACY` (fallback) |
|---|---|---|
| pkg-config modules | `wpe-platform-2.0` + `wpe-platform-headless-2.0` | `wpebackend-fdo-1.0` |
| Display acquisition | `wpe_display_headless_new()` + `wpe_display_connect()` | EGL display derived from GDK (Wayland/X11) |
| Backend object | none — WebKit creates the `WPEView` | `wpe_view_backend_exportable_fdo_egl_create()` |
| View construction | `"display"` property on `WebKitWebView` | `"backend"` property on `WebKitWebView` |
| Frame delivery | `WPEView::buffer-rendered` signal → `WPEBuffer*` | `export_fdo_egl_image` / `export_shm_buffer` callbacks |
| Loader init | not required | `wpe_loader_init("libWPEBackend-fdo-1.0.so.1")` |
| Activity/fullscreen/pointer-lock | `wpe_view_*` calls after `webkit_web_view_get_wpe_view()` | `wpe_view_backend_*` handlers on the exportable |

CMake's detection is more careful than a plain `pkg_check_modules`. A `wpe-platform-2.0.pc` file can be present on a machine whose WebKit was rebuilt **without** WPEPlatform support, in which case the plugin would compile against headers lacking the required symbols. The build therefore runs a `check_cxx_source_compiles` probe that actually calls `webkit_web_view_get_wpe_view()`, linking with the full `*_LINK_LIBRARIES` paths so the check also succeeds when WPE lives in a non-system prefix such as `~/.local/opt/wpe`. Only a passing probe sets `HAVE_WPE_PLATFORM=1`; otherwise the build silently downgrades to the FDO arm, and errors out only when neither backend is usable.

Sources: [CMakeLists.txt](zikzak_inappwebview_linux/linux/CMakeLists.txt#L67-L122), [WPE_BACKEND.md](zikzak_inappwebview_linux/WPE_BACKEND.md#L16-L40)

The same non-system-prefix concern drives the RPATH strategy. The plugin sets `INSTALL_RPATH`/`BUILD_RPATH` to `$ORIGIN`, then appends the WPE `libdir` when it is outside `/usr/lib`, and exports `LINKER:-rpath-link,<libdir>` on the target's `INTERFACE` so the *app* link can resolve WPE's transitive dependencies. WPE itself is explicitly **not** bundled: `zikzak_inappwebview_linux_bundled_libraries` is set to an empty string with a comment stating that shipping WPE is out of scope, because WPE's helper processes (`WPEWebProcess`, `WPENetworkProcess`, `WPEGPUProcess`) load from the install's own `libexec` path.

Sources: [CMakeLists.txt](zikzak_inappwebview_linux/linux/CMakeLists.txt#L261-L313)

`InAppWebView::IsWpeWebKitAvailable()` closes the loop at runtime with a function-local `static` memo. On the WPEPlatform arm it simply latches `true` — the display is created later, inside `InitWpeBackend()`. On the legacy arm it performs real work: it resolves `/proc/self/exe`, checks for a bundled `lib/libWPEBackend-fdo-1.0.so.1`, exports `WPE_BACKEND_LIBRARY` and a prepended `LD_LIBRARY_PATH` so the *child* web process finds the same backend, and only then calls `wpe_loader_init()`, falling back to the system soname.

Sources: [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L190-L244)

## Headless WPEPlatform Initialization

The WPEPlatform constructor path is short, and each step maps to something the missing display server would otherwise have provided.

```mermaid
sequenceDiagram
    participant Ctor as InAppWebView ctor
    participant BE as InitWpeBackend()
    participant Disp as WPEDisplayHeadless
    participant WV as InitWebView()
    participant T2 as WPEToplevel
    participant Tex as CustomPlatformView

    Ctor->>BE: IsWpeWebKitAvailable() guard
    BE->>Disp: wpe_display_headless_new()
    BE->>Disp: wpe_display_connect(&error)
    BE->>Disp: wpe_display_get_egl_display(&error)
    Note over BE: null EGL display => software mode,<br/>error cleared, not fatal
    Ctor->>WV: params (settings, webContext, networkSession)
    WV->>WV: g_object_new(WEBKIT_TYPE_WEB_VIEW, "display", wpe_display_, ...)
    WV->>WV: webkit_web_view_get_wpe_view(webview_)
    WV->>WV: g_signal_connect(wpe_view_, "buffer-rendered")  [BEFORE map]
    WV->>T2: wpe_view_get_toplevel(wpe_view_)
    WV->>T2: wpe_toplevel_scale_changed(gtk scale)
    WV->>WV: wpe_view_map() + wpe_view_focus_in()
    WV->>T2: wpe_toplevel_resize(w, h)
    Tex->>WV: AttachChannel(messenger, texture_id_)
```

Three details carry disproportionate weight. First, the **`buffer-rendered` signal is connected before `wpe_view_map()`**, with a comment stating why: mapping starts frame production, so connecting afterwards would drop the first frame and leave the texture empty until the next invalidation. Second, `WPEDisplayHeadless` tracks no real display scale, so the plugin reads `gtk_widget_get_scale_factor()` off the cached `GtkWindow*`, pushes it into WPE via `wpe_toplevel_scale_changed()`, and subscribes to `notify::scale-factor` on that window so a GNOME/Ubuntu display-settings change propagates to both WPE's render resolution and Flutter's reported frame size. Third, the view is explicitly **mapped and focused** — an unmapped or unfocused WPE view does not produce frames or route input, which is the WPE analogue of "realize the widget".

Sources: [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L619-L658), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L766-L913)

A `WPEDisplay` is created **per webview**, not per process. There is no shared display object in `InAppWebView`; the only shared state is the `WebKitWebContext` (from `WebViewEnvironment`) and the process-wide custom-scheme registry. That registry exists because WebKit offers no unregister API and registers URI schemes on the *shared* `WebKitWebContext`, which outlives individual webviews: a `static` handler keyed on `{WebKitWebContext*, scheme}` resolves the owning view, and each destructor removes its own entries so the handler can never dereference a freed owner.

Sources: [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L96-L108), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L385-L400)

### The Display/Context split in WebViewEnvironment

`WebViewEnvironment` is the plugin's only route to a custom `WebKitWebContext`. Its master channel `wtf.zikzak/flutter_webview_environment` accepts `getAvailableVersion` (assembled from `webkit_get_major/minor/micro_version()`) and `create`, which builds a context with `time-zone-override` when supplied and applies cache model, spell-checking, preferred languages, automation allowance, web-process extensions directory and sandbox paths. Each created context gets a **child channel delegate** at `wtf.zikzak/flutter_webview_environment_<id>` that answers per-instance queries (`isSpellCheckingEnabled`, `getSpellCheckingLanguages`, `getCacheModel`, `isAutomationAllowed`) and owns the `g_object_unref`.

The `dispose` handler there is a small lesson in Flutter-native teardown ordering: it responds **before** invoking `disposeCallback_`, because the callback erases the `unique_ptr` that owns `this`, and returning into the remainder of `HandleMethodCall` on a freed object would only be safe by luck.

Sources: [webview_environment.h](zikzak_inappwebview_linux/linux/webview_environment.h#L22-L97), [webview_environment.cc](zikzak_inappwebview_linux/linux/webview_environment.cc#L42-L75), [webview_environment.cc](zikzak_inappwebview_linux/linux/webview_environment.cc#L174-L270)

## The Frame Path: Zero-Copy EGL and Its Pixel Fallback

This is the part of the Linux implementation with no analogue on the other desktop targets, and the part where the interesting engineering lives. Flutter consumes the page through either an `FlTextureGL` (`populate()` hands back a GL texture name) or an `FlPixelBufferTexture` (`copy_pixels()` hands back a CPU pointer). `CustomPlatformView` picks between them once, at construction, using an env override and a live GL capability probe that creates a throwaway `GdkWindow` and asks for a `GdkGLContext`.

| Selection | Condition | Texture type | Who supplies pixels |
|---|---|---|---|
| GL texture | `ZIKZAK_INAPPWEBVIEW_LINUX_DISABLE_GL` unset **and** GDK GL context obtainable | `InAppWebViewEGLTexture` (`FlTextureGL`) | zero-copy EGL image, or its own pixel upload after latch-off |
| Pixel buffer texture | GL disabled/unavailable | `InAppWebViewTexture` (`FlPixelBufferTexture`) | webview's CPU buffer; calls `SetPixelReadbackRequired(true)` |

The critical coupling is the last cell of the second row. The WPE buffer callback fills the CPU pixel buffer **only while pixel readback is required**, so the pixel-buffer texture must announce itself; otherwise nothing is ever copied and the widget paints a 1×1 transparent default. This is the failure mode documented in `render_path.h` as issue #442 — while an EGL image was imported, no pixel buffer was filled, so any texture that could not sample the image had nothing to draw.

The routing rule itself is extracted into a pure inline function, `FramePathFor(egl_display_available, is_dma_buf, egl_import_failed, pixel_readback_required)`, returning `kZeroCopyEgl` or `kPixelBuffer`. Keeping it pure makes it exhaustively testable: `render_path_test.cc` runs a seven-case table plus a 16-combination bitmask sweep asserting that zero-copy is chosen *only* when a DMA-BUF frame is importable **and** nobody needs the CPU copy.

Sources: [utils/render_path.h](zikzak_inappwebview_linux/linux/utils/render_path.h#L1-L42), [test/render_path_test.cc](zikzak_inappwebview_linux/linux/test/render_path_test.cc#L24-L66), [custom_platform_view.cc](zikzak_inappwebview_linux/linux/in_app_webview/custom_platform_view.cc#L96-L116)

```mermaid
flowchart LR
    B["WPEBuffer from<br/>buffer-rendered"] --> D{"is_dma_buf?"}
    D -->|no, SHM| S["wpe_buffer_shm_get_data<br/>memcpy + BGRA->RGBA"]
    D -->|yes| P{"FramePathFor"}
    P -->|kZeroCopyEgl| E["wpe_buffer_import_to_egl_image<br/>keep buffer, no CPU touch"]
    P -->|kPixelBuffer| G["wpe_buffer_import_to_pixels<br/>(GBM path) + BGRA->RGBA"]
    E --> T["Flutter samples GL texture"]
    S --> Q["swap into pixel_buffers_[idx]"]
    G --> Q
    Q --> U["glTexSubImage2D / glTexImage2D"]
    U --> T
    E -.->|"import rejected in populate()"| L["disable_zero_copy()<br/>latches, sets readback required"]
    L --> Q
```

`OnWpePlatformBufferRendered` implements three prioritized strategies under a single `wpe_buffer_mutex_`. Priority 1 attempts the EGL import, but only if `FramePathFor` allows it; a failure sets `egl_import_failed_ = true`, a **per-instance** latch (a process-wide latch would let one transient failure disable zero-copy for every view) that is cleared on web-process termination, since a restart recreates the EGL context. Priority 2 handles SHM buffers directly through `wpe_buffer_shm_get_data()`, memcpying into the write slot of a double buffer and converting ARGB8888→RGBA when needed. Priority 3 is the generic `wpe_buffer_import_to_pixels()` GBM path, used when EGL failed but a GBM device exists.

Buffer lifetime is handled with deliberate asymmetry. The **previous** buffer is released to WPE via `wpe_view_buffer_released()` only *after* the new one is stored, because the EGL image's backing DMA-BUF memory must stay valid until a replacement exists. And the EGL image itself is **never destroyed** by the plugin: `wpe_buffer_import_to_egl_image()` is transfer-none and caches the image for the buffer's lifetime, while WPE recycles buffers — destroying it would make WPE hand back a dead image for a recycled buffer, so binding would fail and Flutter would keep drawing stale frames. The code drops only its own reference.

Sources: [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L1360-L1540)

### Verifying an import that "succeeded"

The subtlest guard in the whole render path lives in the EGL texture's `populate()`. `glEGLImageTargetTexture2DOES()` can fail **silently** — an EGL image only imports into a GL context that can reach the display it was created on; when it cannot, the driver either raises a GL error or, worse, leaves the texture without storage while reporting success. Flutter then samples an empty texture and the widget area goes black with nothing in the log.

The plugin's answer is twofold: check `glGetError()` *and* verify the outcome with `glGetTexLevelParameteriv(GL_TEXTURE_WIDTH/HEIGHT)`. That verification is keyed on the exact `{egl_image pointer, width, height}` triple, because a later same-size image can fail to bind without a GL error — trusting dimensions alone would accept it on an earlier success and draw a stale frame. On rejection, `disable_zero_copy()` latches the texture off, **zeroes the cached texture dimensions** so the pixel path reallocates rather than updates in place, clears the verification key, and calls `webview->SetPixelReadbackRequired(true)` so the WPE callback starts filling the CPU buffer. The latch is one-directional for the object's lifetime; recovery is a process restart.

Every GL entry point in this path is gated on `HasCurrentGLContext()`, which resolves `eglGetCurrentContext` and `glXGetCurrentContext` via `dlsym` on `libEGL.so.1`/`libGLX.so.0`. The header documents why libepoxy cannot be used for this: epoxy's dispatch wrappers route through `epoxy_get_proc_address`, which **asserts that a context is current** — a catch-22 when the whole question is whether one exists. WPE invokes these callbacks from its own thread, which frequently has no context, so `populate()` returns either the cached texture name or an explicit `GError` ("will retry") rather than crashing.

Sources: [inappwebview_egl_texture.cc](zikzak_inappwebview_linux/linux/in_app_webview/inappwebview_egl_texture.cc#L123-L176), [inappwebview_egl_texture.cc](zikzak_inappwebview_linux/linux/in_app_webview/inappwebview_egl_texture.cc#L237-L273), [utils/gl_context.h](zikzak_inappwebview_linux/linux/utils/gl_context.h#L1-L84)

### Pixel format normalization

Both CPU paths converge on `ConvertARGB32ToRGBA`, which resolves the endianness mismatch between Cairo's native-endian ARGB32 (BGRA in memory on little-endian) and Flutter's RGBA8888. It has four implementations selected at compile time — NEON (`vld4_u8`/`vst4_u8`, 8 px/iter), SSSE3 (`_mm_shuffle_epi8`, 4 px/iter), SSE2 (mask-and-shift, 4 px/iter), and a scalar 4-px-unrolled fallback. CMake enables the right ISA by probing `-mssse3` then `-msse2` on x86_64, and relies on NEON being unconditional on aarch64. Every path deliberately **preserves premultiplied alpha** — no un-premultiplication happens anywhere, because WPE's SHM data and Flutter's texture expectation are both premultiplied.

Sources: [in_app_webview/simd_convert.h](zikzak_inappwebview_linux/linux/in_app_webview/simd_convert.h#L9-L46), [CMakeLists.txt](zikzak_inappwebview_linux/linux/CMakeLists.txt#L137-L156)

### Environment variables that select the mode

Each of these is read once at start-up, so it must be set before the app runs.

| Variable | Effect |
|---|---|
| `ZIKZAK_INAPPWEBVIEW_LINUX_DISABLE_GL=1` | use the CPU pixel-buffer texture instead of a GL texture |
| `ZIKZAK_INAPPWEBVIEW_LINUX_DISABLE_ZERO_COPY=1` | keep the GL texture but upload pixels from the first frame |
| `LIBGL_ALWAYS_SOFTWARE=1` | standard Mesa switch; WPE renders into SHM buffers |
| `ZIKZAK_INAPPWEBVIEW_SKIP_DMABUF_CHECK=1` | bypass the VM/GPU-driver detection entirely |

Note that `ZIKZAK_INAPPWEBVIEW_LINUX_DISABLE_ZERO_COPY` is read as "set to any value" — `=0` selects the pixel path too. An `InAppBrowser` has no zero-copy texture of its own (its GL area samples from its own context), so it always requests the CPU copy regardless of these settings.

Sources: [custom_platform_view.cc](zikzak_inappwebview_linux/linux/in_app_webview/custom_platform_view.cc#L14-L22), [WPE_BACKEND.md](zikzak_inappwebview_linux/WPE_BACKEND.md#L1-L14)

The VM detection feeding `LIBGL_ALWAYS_SOFTWARE` is a self-contained heuristic in `software_rendering.cc`: it scans `/sys/class/dmi/id/product_name` and `sys_vendor` against indicators like `QEMU`, `KVM`, `VMware`, `Hyper-V`, `UTM`, checks `/proc/cpuinfo` for the `hypervisor` flag, and treats `virtio`/`vmwgfx` DRI drivers as problematic. A **known-good driver short-circuits everything** — `nvidia`, `nouveau`, `amdgpu`, `radeon`, `i915` and `xe` (resolved through `readlink` on `/sys/class/drm/card0/device/driver` and `renderD128`) mean hardware rendering even inside a VM.

Sources: [utils/software_rendering.cc](zikzak_inappwebview_linux/linux/utils/software_rendering.cc#L21-L178)

## Native Object Model and Channel Topology

The plugin's channel naming follows one convention with two shapes. Managers own a **static** channel derived from a `METHOD_CHANNEL_NAME`; per-instance objects own a **prefixed** channel whose suffix is an id assigned on the Dart side.

| Owner | Channel name | Kind |
|---|---|---|
| `InAppWebViewManager` | `wtf.zikzak/zikzak_inappwebview_...` (manager constant) | static |
| `InAppWebView` / `WebViewChannelDelegate` | `wtf.zikzak/zikzak_inappwebview_<id>` | per-instance |
| `CustomPlatformView` | `wtf.zikzak/custom_platform_view_<textureId>` + `..._events` | per-instance |
| `HeadlessWebViewChannelDelegate` | `wtf.zikzak/..._<stringId>` | per-instance |
| `InAppBrowser` | `wtf.zikzak/zikzak_inappbrowser_<id>` | per-instance |
| `CookieManager` / `ProxyManager` / `CredentialDatabase` / `WebViewEnvironment` | `wtf.zikzak/zikzak_inappwebview_{cookiemanager,proxycontroller,credential_database}` / `wtf.zikzak/flutter_webview_environment` | static |
| `WebMessageChannel` / `WebMessageListener` / `FindInteractionController` | prefixed with per-instance id | per-instance |

`ChannelDelegate` factors the boilerplate: it constructs an `FlStandardMethodCodec` channel in its constructor, installs a `static` trampoline that casts `user_data` back to the subclass, and unregisters the handler plus unrefs the channel in its destructor. `invokeMethod` / `invokeMethodWithResult` give native→Dart calls the same object.

The `textureId` returned by `createInAppWebView` is load-bearing: Dart uses that single integer as *both* the texture id and the controller/view id, which is why `CustomPlatformView` registers the texture first, reads its id via `fl_texture_get_id()`, and only then calls `webview_->AttachChannel(messenger, texture_id_)`. Two `AttachChannel` overloads exist — an `int64_t` form for widgets and a string form for headless/browser use, the latter taking an `is_full_channel_name` flag so `InAppBrowser` can pass an already-prefixed name while `HeadlessInAppWebView` passes a bare id.

Sources: [in_app_webview.h](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.h#L126-L146), [types/channel_delegate.cc](zikzak_inappwebview_linux/linux/types/channel_delegate.cc#L7-L58), [custom_platform_view.cc](zikzak_inappwebview_linux/linux/in_app_webview/custom_platform_view.cc#L123-L155), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L345-L383)

`CustomPlatformView` also wires the two callbacks that make the widget feel native. `SetOnFrameAvailable` pulls the current EGL image from the webview (`GetCurrentEglImage`) and pushes it into the EGL texture *before* calling `MarkTextureFrameAvailable()` — ordering matters, because Flutter may call `populate()` immediately after the mark. `SetOnCursorChanged` feeds an `EventChannel` (`cursorChanged` events) that the Dart side maps through a ~70-entry CSS-cursor table onto `SystemMouseCursor`, so hover feedback comes from WebKit's own cursor resolution rather than Dart-side hit testing.

Sources: [custom_platform_view.cc](zikzak_inappwebview_linux/linux/in_app_webview/custom_platform_view.cc#L142-L179), [custom_platform_view.dart](zikzak_inappwebview_linux/lib/src/in_app_webview/custom_platform_view.dart#L13-L79)

## Headless WebViews and In-App Browser

A `HeadlessInAppWebView` is not a separate engine — it is an `InAppWebView` with no widget. The manager's `run` handler parses `initialSize` (defaulting to 800×600), settings, URL request, data, file, environment id and **initial user scripts**, then constructs a `HeadlessInAppWebView` that owns a `shared_ptr<InAppWebView>`. The comment on the user-script block records a fixed divergence: the visible view always forwarded `initialUserScripts` but the headless path dropped them, so a script only ran if the app re-added it from `onWebViewCreated`.

The headless wrapper layers two channel surfaces onto one engine: `AttachChannel(messenger, id, false)` creates the standard webview channel the Dart controller expects, and a `HeadlessWebViewChannelDelegate` adds headless-only methods (`setSize`, `getSize`, `dispose`) on a parallel channel. `dispose()` is implemented as a manager deregistration, which triggers the destructor via `unique_ptr` erasure.

`InAppBrowser` goes the other direction: it creates a real `GtkWindow` with an optional toolbar, URL bar, progress indicator and menu items, then embeds a WPE webview inside it. It attaches the shared engine to its own channel with `is_full_channel_name = true` and registers itself as the webview's `inAppBrowserDelegate_`, letting `WebViewChannelDelegate` forward browser-specific calls upward. Because its GL area samples the EGL image in its own context, it always sets pixel readback.

Sources: [headless_in_app_webview_manager.cc](zikzak_inappwebview_linux/linux/headless_in_app_webview/headless_in_app_webview_manager.cc#L110-L211), [headless_in_app_webview.cc](zikzak_inappwebview_linux/linux/headless_in_app_webview/headless_in_app_webview.cc#L12-L63), [in_app_browser.h](zikzak_inappwebview_linux/linux/in_app_browser/in_app_browser.h#L48-L63), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L488-L493)

## Asynchronous Safety: Lifetime Flags and Detached Compiles

WPE and WebKit deliver most events from their own threads and their own main loop, while Flutter may dispose a webview at any moment. The native layer handles this with three complementary mechanisms rather than a single lock.

`is_disposing_` is an atomic set first thing in the destructor; it short-circuits callbacks that arrive mid-teardown. `lifetime_flag_` is a `shared_ptr<atomic<bool>>` copied into every async completion — `evaluate_javascript`, timer callbacks, content-filter compiles — so a callback that fires after the object is freed can inspect the flag (which outlives the destructor because the lambda holds a copy) and bail. `ContentBlockerHandler` extends the same idea to WebKit's filter-store worker: its destructor walks `pending_compiles_` and nulls each context's `handler` pointer before clearing the list, so the completion callback cannot dereference a freed handler.

The constructor's content-blocker path is the canonical shape: the initial load is deferred into the `setContentBlockers` completion, guarded by `lifetime_flag_`, and even a compile **failure** proceeds to load content rather than leaving a blank view.

Sources: [in_app_webview.h](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.h#L615-L626), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L294-L343), [content_blocker_handler.cc](zikzak_inappwebview_linux/linux/content_blocker/content_blocker_handler.cc#L51-L66)

Teardown of the WPEPlatform backend reverses construction in a strict order: set `is_disposing_` and drop `lifetime_flag_`, remove custom-scheme registry entries, disconnect `buffer-rendered`, drop any pending buffer via `wpe_view_buffer_released()` and null the EGL image, then `wpe_view_focus_out` → `wpe_view_unmap` → `wpe_view_closed`, clear `wpe_display_`, and only then `g_object_unref(webview_)`.

Sources: [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L385-L400), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L537-L617)

## Supporting Managers: Storage, Credentials, Proxy, Content Blockers

The remaining managers are conventional `ChannelDelegate` subclasses over WebKit's C API, but two design choices are Linux-specific. `CredentialDatabase` uses **libsecret** (the Secret Service D-Bus API, so gnome-keyring or KDE Wallet) with a dedicated schema, storing only usernames in an on-disk index file — passwords never leave the keyring, and the index exists because `getAllAuthCredentials` must enumerate protection spaces the keyring cannot list. `CookieManager` wraps `WebKitCookieManager` with **libsoup** cookie objects, translating `SoupCookie` ↔ Dart maps including `sameSite`. `ProxyManager` builds `WebKitNetworkProxySettings` from rules plus bypass lists and applies them per `WebKitNetworkSession`. `ContentBlockerHandler` compiles JSON rule lists through `webkit_user_content_filter_store_new()` into an app-id-scoped directory under `$XDG_CACHE_HOME` (falling back to `/tmp`), with `webkit_user_content_manager_remove_all_filters()` guarded by a `WEBKIT_IS_USER_CONTENT_MANAGER()` type check because the manager becomes invalid when the webview dies.

Sources: [credential_database.h](zikzak_inappwebview_linux/linux/credential_database/credential_database.h#L52-L120), [cookie_manager.h](zikzak_inappwebview_linux/linux/cookie_manager.h#L46-L60), [proxy_manager.h](zikzak_inappwebview_linux/linux/proxy_manager.h#L40-L58), [content_blocker_handler.cc](zikzak_inappwebview_linux/linux/content_blocker/content_blocker_handler.cc#L16-L107)

Diagnostic output is unified through `utils/log.h`, which prefixes every line with `[zikzak_inappwebview]` and routes through `g_message`/`g_warning`. The `debugLoggingFlag()` is a process-wide atomic that mirrors the Dart `debugLoggingSettings.enabled` default (on in debug builds, off under `NDEBUG`) and is refreshed by `applyDebugLoggingSetting()` on **every** webview, headless-webview and browser creation call — so an error log emitted before the first creation still respects the build default, and `errorLog()` output survives release builds.

Sources: [utils/log.h](zikzak_inappwebview_linux/linux/utils/log.h#L19-L84), [in_app_webview_manager.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview_manager.cc#L67-L71)

## Dart-Side Surface and Linux-Only Extensions

`LinuxInAppWebViewPlatform` extends `InAppWebViewPlatform` and is installed by `registerWith()`, which assigns `InAppWebViewPlatform.instance`. It constructs the Linux controller, widget, cookie manager, browser, headless webview, proxy controller, find-interaction controller, web-message trio, and the storage classes — and deliberately returns **static stubs** for `ChromeSafariBrowser`, `ServiceWorkerController` and `WebAuthenticationSession` so that `isClassSupported`-style static queries return an answer instead of throwing a missing-implementation exception.

Because WPE exposes capabilities the shared platform interface does not model, a set of methods exists only on `LinuxInAppWebViewController` and is reached by casting the controller's `platform` object: focus and pointer lock (`requestFocus`, `requestPointerLock`), visibility and scale (`isVisible`, `setVisible`, `getScreenScale`, `setScreenScale`, `setTargetRefreshRate`), fullscreen (`requestEnterFullscreen`, `requestExitFullscreen`), audio (`isMuted`, `setMuted`, `isPlayingAudio`), session state (`saveState`, `restoreState`) and process control (`terminateWebProcess`). These map directly onto the WPE primitives described earlier — `wpe_toplevel_scale_changed`, `wpe_view_focus_in/out`, `wpe_view_map/unmap` and the target-refresh-rate plumbing that `SetupMonitorChangeHandlers` keeps in sync with the GTK monitor.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L17-L141), [in_app_webview.h](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.h#L744-L760)

## Where to Go Next

Continue into the other native implementations to see how the same platform interface is satisfied by structurally different engines — [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos), [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webkit-proguard-and-edge-to-edge-insets), and [Windows via the zikzak_webview_windows Fork: WebView2 and the DevTools Protocol](25-windows-via-the-zikzak_webview_windows-fork-webview2-and-the-devtools-protocol). For the abstractions this implementation plugs into, read [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration) and [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings). The headless engine's cross-platform contract is covered in [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy), and the content-blocker semantics that `ContentBlockerHandler` implements in [Content Blockers, Disposable Lifecycle, and Navigation Guards](21-content-blockers-disposable-lifecycle-and-navigation-guards).