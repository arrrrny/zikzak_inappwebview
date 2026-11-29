Every platform channel payload in this plugin — cookies, navigation actions, JS dialog responses, print settings, proxy rules — crosses the Dart/native boundary as a `Map<String, dynamic>`. Something has to define what those maps look like, guarantee that Dart and Swift/Java/C++ agree on them, and keep that guarantee honest as fields are added. That responsibility sits entirely in **one package**, `zikzak_inappwebview_platform_interface`, under a single directory: `lib/src/domain/entities/`. Everything else in the monorepo *consumes* those entity classes; no other package defines a model.

This page explains that layer end to end: why the fork moved from its inherited `@ExchangeableObject` codegen to **Zorphy** entities, how the two-part `part` file convention works, how `build.yaml` scopes the `zorphy` + `json_serializable` builders, what the generated surface actually contains (it is much larger than `fromJson`/`toJson`), how non-JSON-native types and enums are glued to preserve the wire contract, which models deliberately opted *out* of generation, and what a developer must do — and must never do — when a build goes stale.

## Why Zorphy at All: The Migration's First Principle

The fork did not start on Zorphy, and it never used Freezed — a point worth stating plainly because the migration is often mislabeled. Upstream `flutter_inappwebview` dropped Freezed before 4.x; both upstream 4.x and this fork generated models from in-repo `@ExchangeableObject` / `@ExchangeableEnum` annotations, backed by a custom generator under `dev_packages/generators` plus `zikzak_inappwebview_internal_annotations`. The scale of that layer was **105 `@ExchangeableObject` classes and 94 `@ExchangeableEnum` enums**, all located in `zikzak_inappwebview_platform_interface`; the other packages define no models at all. Zorphy replaced that in-repo generator wholesale, and the old `dev_packages/` toolchain was deleted rather than kept alongside — remaining `ExchangeableObject` mentions in source comments are historical breadcrumbs, not live codegen.

The conversion was executed family by family (JS dialogues → ajax/fetch → console/web-resource → permissions/safe-browsing → navigation → auth/SSL → pull-to-refresh/web-storage → web-message/auth-session → context-menu → webview-environment → chrome-safari → print-job → in-app-browser → remaining types batch), largely via a purpose-built `zorphy_migrator` CLI rather than by hand. Two hard constraints shaped every phase: the **wire format must not change** (native code on all six platforms already decodes these maps), and the **public API must not shrink**. Both were treated as invariants with regression tests attached, and Zorphy's additions (`copyWith`, `==`, `hashCode`, `compareTo`) were classified as pure improvements since nothing was removed.

Sources: [PROGRESS.md](PROGRESS.md#L1-L73), [AGENTS.md](AGENTS.md#L289-L295), [GENERATOR_NOTES.md](zikzak_inappwebview_platform_interface/GENERATOR_NOTES.md#L1-L16)

## The Three-File Convention

Each entity family occupies its own snake_case folder with three files, and the split of authorship between them is the single most important thing to internalize:

| File | Author | Edit by hand? | Contents |
| --- | --- | --- | --- |
| `<name>.dart` | Hand-written (or migrator-generated, then post-processed) | **Yes — this is the source of truth** | `import 'package:zorphy_annotation/...'`, two `part` directives, `@Zorphy(...)` annotation, abstract `$<Name>` class declaring fields as getters, plus hand-written `@JsonKey` glue helpers |
| `<name>.zorphy.dart` | `zorphy` builder | **No** | The concrete immutable class, `copyWith`, `copyWithField`, patch builder, field descriptors, `==`/`hashCode`/`toString`, `toJsonLean`, `XSerialization` extension, `compareTo` extension |
| `<name>.g.dart` | `json_serializable` builder | **No** | `_$XFromJson` / `_$XToJson` only — the two `checkedCreate`-wrapped functions |

The abstract `$Cookie` in `cookie.dart` is the authoring surface: getters declare the shape, and the generator emits a *separate concrete* `Cookie` class from them. Because the concrete class does not extend the abstract one, nothing is inherited — which is exactly why static helpers like `fromMap` from the old codegen could not simply carry over, and why platform code had to be mechanically rewritten from `X.fromMap(m)!` to `X.fromJson(m)`.

```mermaid
graph LR
  subgraph AUTHOR["Hand-written (tracked, reviewable)"]
    A["cookie.dart<br/>@Zorphy + abstract `$Cookie`"]
    G["glue helpers<br/>_sameSiteFromJson / ToJson"]
  end
  subgraph GEN["Generated (never edit)"]
    B["cookie.zorphy.dart<br/>class Cookie + copyWith + Patch"]
    C["cookie.g.dart<br/>_$CookieFromJson / ToJson"]
  end
  A -->|"zorphy builder"| B
  A -->|"json_serializable builder"| C
  A -.->|"part files reference helpers"| G
  B -->|"_$CookieToJson(this)"| C
  G -->|"@JsonKey(toJson:/fromJson:)"| C
```

Concretely, `cookie.dart` declares 49 lines of intent, `cookie.zorphy.dart` expands to 564 lines of generated class surface, and `cookie.g.dart` is 38 lines of pure serialization. The generator carries the `// ZorphyGenerator` / `// JsonSerializableGenerator` banners and `// GENERATED CODE - DO NOT MODIFY BY HAND`, so provenance is unambiguous in review.

Sources: [cookie.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.dart#L1-L49), [cookie.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.zorphy.dart#L1-L46), [cookie.g.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.g.dart#L1-L38), [PROGRESS.md](PROGRESS.md#L432-L437)

## What the Pipeline Actually Produces

It is tempting to describe Zorphy output as "immutable models with JSON." That undersells it by roughly 500 lines per family. The generated class carries seven distinct capability groups, all visible in the `Cookie` output:

**Construction and identity.** A single generative constructor with every field as a named parameter, `fromJson` factory, structural `operator ==`, `Object.hash`-based `hashCode`, and a field-by-field `toString`.

**Three parallel update paths.** `copyWith(...)` uses `?? this.x` semantics (null means "keep"); `copyWithField<T>(Field<Cookie, T> field, T value)` is a type-safe single-field setter keyed on `field.name`, added by the 2.4.3 generator line and throwing `ArgumentError.value` on unknown names; and `copyWithCookie({...})` / `patchWithCookie([CookiePatch?])` implement a deferred-patch protocol where a `CookiePatch` accumulates `withName(...)`-style mutations into a `patchMap` and is applied later via `applyTo(entity)`. Patches may hold a raw value, a `Patch` object, or a function of the current value.

**Property-helper extension.** For every field, `hasX` / `noX` / `xRequired` getters, plus enum-aware conveniences (`isSameSiteLAX`, `isSameSiteSTRICT`, `isSameSiteNONE`) — `xRequired` throws `StateError` when the nullable field is absent.

**Serialization extension.** `extension CookieSerialization on Cookie { Map<String, dynamic> toJson() }`. Note that `toJson` lives in an *extension*, not on the class. This has a concrete consequence: `jsonEncode(entity)` will not see it. The documented workaround is explicit wrapping — `jsonEncode((await cb())?.toJson())`.

**Lean serialization.** `toJsonLean()` runs the normal `_$CookieToJson` output through a recursive `_sanitizeJson` pass that strips `__typename` keys from nested maps and lists — a GraphQL-ecosystem artifact inherited from the generator, harmless but present.

**Field descriptors.** `abstract final class CookieFields` exposes `static const name = Field<Cookie, String>('name', _$name)` for each field, enabling the `copyWithField` / query-construction style without stringly-typed access.

**Comparison.** `extension CookieCompareE` provides `compareToCookie(other)`, returning a `Map<String, dynamic>` of field name → thunk for every differing field — a diff shape rather than a boolean.

| Capability | Where it lives | Present in every Zorphy entity |
| --- | --- | --- |
| Generative constructor + `fromJson` | `.zorphy.dart` | Yes |
| `copyWith` (null-coalescing) | `.zorphy.dart` | Yes |
| `copyWithField<T>(Field, T)` | `.zorphy.dart` | Yes (2.4.3+) |
| `copyWith<Name>` / `patchWith<Name>` / `<Name>Patch` | `.zorphy.dart` | Yes |
| `hasX` / `noX` / `xRequired` | `.zorphy.dart` | Yes |
| `toJson()` via `<Name>Serialization` extension | `.zorphy.dart` | Only when `generateJson: true` |
| `toJsonLean()` | `.zorphy.dart` | Only when `generateJson: true` |
| `<Name>Fields` descriptors | `.zorphy.dart` | Yes |
| `compareTo<Name>()` | `.zorphy.dart` | Only when `generateCompareTo: true` |
| `_$XFromJson` / `_$XToJson` | `.g.dart` | Only when `generateJson: true` |

Sources: [cookie.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.zorphy.dart#L46-L101), [cookie.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.zorphy.dart#L260-L276), [cookie.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.zorphy.dart#L390-L457), [cookie.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/cookie/cookie.zorphy.dart#L459-L520), [PROGRESS.md](PROGRESS.md#L252-L261)

## build.yaml: Two Builders, One Directory, Nothing Else

Codegen is opt-in per builder per package, and this fork makes it nearly impossible to run accidentally. Only `zikzak_inappwebview_platform_interface` configures real builders; its `build.yaml` is 16 lines and does three things:

```yaml
targets:
  $default:
    sources:
      exclude:
        - example/**.dart
    builders:
      zorphy:zorphy:
        enabled: true
        generate_for:
          - lib/src/domain/entities/**
      json_serializable:json_serializable:
        enabled: true
        generate_for:
          - lib/src/domain/entities/**
```

The `generate_for` glob is the load-bearing line. Both builders are confined to `lib/src/domain/entities/**`, which means the ~100 hand-written classes elsewhere in the package (`PlatformProcessGlobalConfig`, `ContentBlocker`, `WebUri`, the platform facades) are structurally ineligible for generation even if an annotation were to appear. Every `.zorphy.dart` file in the repository lives under that directory — this is verifiable and was explicitly checked when a spec assumed Zorphy generated controller DI wiring.

The dependency split is equally deliberate. Runtime needs only the **annotation** package, declared as a normal dependency with a version constraint so the package stays publishable; the **generators** are dev-only:

| Dependency | Scope | Version | Role |
| --- | --- | --- | --- |
| `zorphy_annotation` | `dependencies` | `^2.4.3` | `@Zorphy`, `ZorphyKind`, `Field`, `Patch`, `PatchBase` at runtime |
| `json_annotation` | `dependencies` | `^4.12.0` | `@JsonKey`, `$checkedCreate`, `$checkedConvert` |
| `build_runner` | `dev_dependencies` | `^2.4.13` | Build orchestration |
| `zorphy` | `dev_dependencies` | `^2.4.3` | The `zorphy:zorphy` builder |
| `json_serializable` | `dev_dependencies` | `^6.8.0` | The `json_serializable:json_serializable` builder |

By contrast, `zikzak_inappwebview`, `zikzak_inappwebview_android`, and `zikzak_inappwebview_ios` carry `build.yaml` files that only exclude `example/**.dart` from the default target — no builders enabled. They depend on `build_runner` in dev_dependencies for tooling symmetry, but running `build_runner` there generates nothing. Notably, **no CI job and no script in `scripts/local_ci.sh` invokes `build_runner`**; the checked-in generated files *are* the build artifact, so CI compiles them rather than regenerating them.

Sources: [build.yaml](zikzak_inappwebview_platform_interface/build.yaml#L1-L16), [pubspec.yaml](zikzak_inappwebview_platform_interface/pubspec.yaml#L18-L36), [zikzak_inappwebview/build.yaml](zikzak_inappwebview/build.yaml#L1-L4), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L43-L50), [specs/011-split-controller-domains/tasks.md](specs/011-split-controller-domains/tasks.md#L69-L73)

## Running the Generator

The canonical command, run from the platform_interface package root:

```bash
cd zikzak_inappwebview_platform_interface
flutter pub run build_runner build --delete-conflicting-outputs
```

`--delete-conflicting-outputs` is not optional in practice. Two generator families claim the same `.g.dart` extension, and a stale-output collision will otherwise abort the build. That flag has a documented side effect worth knowing: during the migration it deleted the *old* `@ExchangeableObject` `.g.dart` files that were still tracked in git, requiring selective restoration of everything outside the family being converted.

There is also a known non-determinism hazard recorded in the migration log: `dart run build_runner build` can hang indefinitely at event-loop idle with zero CPU. The recovery is to run `dart run build_runner clean` first, then rebuild.

```mermaid
flowchart TD
  S["Edit entity .dart<br/>@Zorphy + @JsonKey glue"] --> R["flutter pub run build_runner build<br/>--delete-conflicting-outputs"]
  R --> Z["zorphy builder<br/>.zorphy.dart regenerated"]
  R --> J["json_serializable builder<br/>.g.dart regenerated"]
  Z --> C{"Compiles?"}
  J --> C
  C -- yes --> T["flutter test (platform_interface)"]
  C -- no --> P["Known generator defects<br/>patch committed .zorphy.dart"]
  T --> G["flutter analyze<br/>+ git diff review of *.g.dart / *.zorphy.dart"]
  P --> T
  H["build_runner hangs at idle"] -.->|"dart run build_runner clean, retry"| R
```

Sources: [AGENTS.md](AGENTS.md#L337-L340), [GENERATOR_NOTES.md](zikzak_inappwebview_platform_interface/GENERATOR_NOTES.md#L7-L12), [PROGRESS.md](PROGRESS.md#L449-L456), [PROGRESS.md](PROGRESS.md#L606-L612)

## Bridging to the Wire: `@JsonKey` Glue and Enum Helpers

JSON-native scalars need nothing. Everything else needs explicit glue, and this is where the hand-written half of each entity earns its keep. Four recurring patterns cover essentially the whole layer.

**Sibling entities** get a pair of top-level functions plus a `@JsonKey` on both the abstract getter and the generated field. In `NavigationAction`, `URLRequest`, `FrameInfo` (×2) each receive `_xFromJson` / `_xToJson` helpers that delegate to `X.fromJson((value as Map).cast<String, dynamic>())` and `x?.toJson()`. The `.cast<String, dynamic>()` is mandatory: platform channels deliver `Map<dynamic, dynamic>`, and a plain `as Map<String, dynamic>` cast throws at runtime.

**Enums** fall into three wire disciplines, and the distinctions are behavioral, not cosmetic:

| Wire shape | Mechanism | Example |
| --- | --- | --- |
| Sequential ints (`.index` matches legacy `_nativeValue`) | No glue; plain `final X? field` | `JsAlertResponseAction`, `NavigationActionPolicy` |
| Non-sequential ints | Explicit `_wire` const list + `xFromWire` / `xToWire` lookup by `indexOf` | `ActionModeMenuItem` → `[0, 1, 2, 4]` |
| Strings | `_wire` const list of native strings + lookup | `HTTPCookieSameSitePolicy` → `['Lax', 'Strict', 'None']` |
| Platform-dependent ints | Per-field `switch (defaultTargetPlatform)` in the entity | `NavigationType` |

`NavigationType` is the sharpest case: iOS/macOS transmit `WKNavigationType` raw values (`LINK_ACTIVATED => 0` … `OTHER => -1`), Windows transmits WebView2 navigation kinds (`LINK_ACTIVATED => 0, BACK_FORWARD => 1, RELOAD => 2, OTHER => 3`), and **Android transmits nothing** — `toJson` returns `null` there. The generated field carries `@JsonKey(toJson: _navigationTypeToJson, fromJson: _navigationTypeFromJson)` and the platform dispatch lives in the hand-written source, reproducing the old `toNativeValue`/`fromNativeValue` switch exactly.

**Non-JSON-native value types** get small dedicated helpers: `Color` via a hex `UtilColor` pair, `WebUri` via `toString()` / parse, `Uint8List` via base64-ish or list conversion, `EdgeInsets`, `ContentBlocker` lists via `_deserializeContentBlockers` / `_serializeContentBlockers`.

**Defaults** are expressed as `@JsonKey(defaultValue: ...)` on the *generated* field, sourced from the same annotation on the abstract getter. Because Zorphy emits non-required constructor params with `?? default` initializer expressions, `InAppWebViewSettings()` still constructs successfully with all 153 fields defaulted — a hard requirement since that class is instantiated empty in dozens of call sites. That settings entity carries 123 `@JsonKey` annotations, of which 105 are `defaultValue` declarations.

Sources: [navigation_action.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/navigation_action/navigation_action.dart#L29-L62), [navigation_action.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/navigation_action/navigation_action.dart#L82-L140), [enums/action_mode_menu_item.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/action_mode_menu_item.dart#L13-L27), [enums/http_cookie_same_site_policy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/http_cookie_same_site_policy.dart#L22-L32), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L100-L139), [in_app_webview_settings.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.zorphy.dart#L11-L25)

## Public Surface: Barrels, `show` Clauses, and a Publish Incident

Consumers never deep-import `src/`. They import `package:zikzak_inappwebview_platform_interface/...` and reach entities through two barrels: `lib/src/main.dart` (the package's public root, which re-exports `types/main.dart`) and `lib/src/types/main.dart`, a 410-line file that re-exports each entity from its `domain/entities/...` path.

The `show` clauses there are not stylistic. Because Zorphy places `toJson` inside a `<Name>Serialization` extension, a plain `export '...cookie.dart';` would surface the class while silently hiding the extension carrying `toJson` — so entity exports read `show Cookie, CookieSerialization`. Enum exports additionally re-export the wire helpers where they exist (`show ActionModeMenuItem, actionModeMenuItemFromWire, actionModeMenuItemToWire`), which is what lets `zikzak_inappwebview_android` call `httpCookieSameSitePolicyToWire(sameSite)` when building channel arguments.

This barrel discipline exists because it was learned the hard way. In version 5.0.1 the published package shipped `lib/src/in_app_webview/modules/platform_settings_delegate.dart` importing `'../in_app_webview_settings.dart'` — a path that no longer existed after the entity move — and every downstream consumer failed to compile. The analyzer flagged `uri_does_not_exist`, but no test caught it because the broken file was only reachable from a consumer's build. The regression guard now walks every `.dart` file under `lib/`, resolves every relative `import`/`export`/`part` URI against the filesystem, asserts more than 100 files were scanned (so a wrong working directory cannot produce a silent pass), and fails on any dangling target.

Sources: [main.dart](zikzak_inappwebview_platform_interface/lib/src/main.dart#L1-L30), [types/main.dart](zikzak_inappwebview_platform_interface/lib/src/types/main.dart#L1-L35), [relative_import_integrity_test.dart](zikzak_inappwebview_platform_interface/test/relative_import_integrity_test.dart#L1-L97), [android/cookie_manager.dart](zikzak_inappwebview_android/lib/src/cookie_manager.dart#L1-L9)

## Deliberate Opt-Outs: Where Codegen Stops

Not every model in the tree is generated, and the exceptions are intentional architecture rather than migration debt. Three families are hand-written plain Dart:

**Function-typed fields.** `ContextMenu` carries `onCreateContextMenu`, `onHideContextMenu`, and `onContextMenuActionItemClicked` callbacks. The Zorphy generator cannot express function-typed getters — they break generated source (tracked as an upstream generator limitation) — so the class is hand-written with a hand-rolled `fromMap`/`toMap` that serializes only `menuItems` and `settings`, plus `fromJson`/`toJson` aliases delegating to them so the wire matches the old codegen exactly. `ContextMenuItem`, `ChromeSafariBrowserMenuItem`, `ChromeSafariBrowserSecondaryToolbar`, `ChromeSafariBrowserActionButton`, `InAppBrowserMenuItem`, and `ScriptHtmlTagAttributes` opt out for the same reason.

**Mutable-by-design behavior objects.** `AjaxRequestHeaders` was skip/forked because it exposes `getHeaders` / `setRequestHeader` and its wire form is an *accumulated* header map — behavior a Zorphy value object cannot model. It was rewritten as plain Dart with identical public API and wire.

**Types needing custom polymorphism.** The `TrustedWebActivityDisplayMode` family keeps hand-written implementations (`TrustedWebActivityDefaultDisplayMode`, `TrustedWebActivityImmersiveDisplayMode`) that satisfy the generated interface manually — the fieldless default mode rejects every field name in `copyWithField`, and the immersive mode routes `displayCutoutMode` / `isSticky` through its parameterless `copyWith`.

The important structural point: these opt-outs sit **inside** `lib/src/domain/entities/` alongside generated families, so `build.yaml`'s glob covers them but no `@Zorphy` annotation exists to trigger generation. They are simply ignored by the builders.

A separate, newer tier of models lives entirely outside the generated world: `zikzak_inappwebview_module`'s `CassetteEntry` and friends, and the umbrella package's `session_recipe/models.dart`, are plain hand-written classes with explicit `toJson`/`fromJson`, no annotations, and no `build_runner` involvement whatsoever. If you are adding a *feature-local* model that never crosses a platform channel, that is the established pattern to follow — not a new Zorphy entity.

Sources: [context_menu.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/context_menu/context_menu.dart#L1-L74), [script_html_tag_attributes.dart](zikzak_inappwebview_platform_interface/lib/src/types/script_html_tag_attributes.dart#L1-L7), [types/main.dart](zikzak_inappwebview_platform_interface/lib/src/types/main.dart#L15-L17), [module/cassette.dart](zikzak_inappwebview_module/lib/src/models/cassette.dart#L1-L46), [session_recipe/models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L1-L41), [CHANGELOG.md](CHANGELOG.md#L187-L187)

## Known Generator Defects and the Patching Contract

The generated files are committed, which creates an unusual obligation: when the generator emits wrong code, the *committed artifact* is patched by hand and the defect is tracked upstream. Two such defects recurred throughout the migration and can still resurface.

**Cross-entity references.** When an entity field's type is another Zorphy entity in the same package, the generator could emit `InvalidType` in the `.zorphy.dart` for that field (including `Field<X, InvalidType>` accessors and `static InvalidType _$x`), failing the build at the `json_serializable` stage. The workaround is to replace `InvalidType` with the real sibling type, making the accessors nullable to match the field. The `.g.dart` is unaffected because it relies on the per-field `@JsonKey` glue rather than on the generated field type. Critically, **regeneration reintroduces the defect** — it is not a one-time fix.

**`dynamic` constructor shape.** `dynamic` fields were emitted as `required dynamic this.x`, changing the constructor's call shape. The patch drops `required` and the `?`.

Both were addressed in the generator (external-type handling via a `!Type` annotation syntax where `FieldDefinition.parse` strips `!` into an `isExternal` flag, `FieldNormalizer` keeps external types plain, and `ImportResolver` skips them), and the repo now pins generator versions that carry the fixes — but the migration log records at least one instance of a fix being merged without its dependency commit, silently reintroducing the bug. The practical rule for contributors: **treat `.zorphy.dart` diffs in a pull request as review surface, not noise.**

Verification of this layer is unusually thorough, and worth knowing before you touch an entity. The platform_interface package carries 34 test files under `test/types/`, organized by entity family, pinning constructor call shapes, exact wire map keys, enum wire integers, `WebUri` string serialization, sibling-entity nesting, null/missing-key tolerance of `fromJson`, and `copyWith` availability. Because the old enum codegen dispatched on `defaultTargetPlatform`, tests that touch platform-dependent wire values wrap assertions in a `withPlatform(TargetPlatform.iOS, ...)` helper that sets and restores `debugDefaultTargetPlatformOverride`.

Sources: [PROGRESS.md](PROGRESS.md#L129-L146), [PROGRESS.md](PROGRESS.md#L606-L612), [PROGRESS.md](PROGRESS.md#L99-L124), [navigation_entities_test.dart](zikzak_inappwebview_platform_interface/test/types/navigation_entities_test.dart#L1-L105), [wire_enum_maps_test.dart](zikzak_inappwebview_platform_interface/test/types/wire_enum_maps_test.dart#L1-L75), [AGENTS.md](AGENTS.md#L356-L367)

## Working Rules

Five rules summarize the operating contract for this layer:

1. **Edit only `<name>.dart`.** Never hand-edit `<name>.zorphy.dart` or `<name>.g.dart` unless you are applying a documented, tracked generator-defect patch — and say so in the PR.
2. **Regenerate from the package root, always with `--delete-conflicting-outputs`.** If the build hangs at idle, `dart run build_runner clean` and retry.
3. **Preserve the wire.** Adding a field is safe; changing an enum's integer, a map key, or a `defaultValue` is a cross-platform protocol break. Add a test in `test/types/` alongside the change.
4. **Remember `toJson` is an extension.** `jsonEncode(entity)` will not call it. Wrap explicitly.
5. **Prefer hand-written plain Dart for feature-local models** that never traverse a method channel; reserve `@Zorphy` for cross-platform payload entities under `lib/src/domain/entities/`.

## Where to Go Next

Having established how models are generated and serialized, the natural next step is the seam those models travel across — see [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration), and how the federated packages are bound to it in [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass). For the dependency mechanics that keep `zorphy_annotation` resolvable across ten pub roots, continue to [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management). The verification culture described above is expanded in [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps), and the broader architectural rationale for the two-tier package split in [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer).