import Cocoa

/// The platform-view container that hosts an `InAppWebView` and accepts file
/// drops (issue #490).
///
/// On macOS the Flutter platform-view container is the NSView actually in the
/// responder chain for an embedded WKWebView, and WebKit's own file-drop path
/// is bypassed for a platform-view-embedded web view. If this container is not
/// a dragging destination, AppKit's file drag session has nowhere to land: the
/// page's `dragover`/`drop` handlers fire but `event.dataTransfer.files` is
/// empty and nothing is ever uploaded. Registering for `.fileURL` here and
/// forwarding the dropped URLs to the web view restores the drop.
final class FileDropContainerView: NSView {
    /// The web view hosted in this container; receives dropped file URLs.
    weak var webView: InAppWebView?

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        registerForDraggedTypes([.fileURL, .string, .URL, .tiff, .png])
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        registerForDraggedTypes([.fileURL, .string, .URL, .tiff, .png])
    }

    private func fileURLs(from sender: NSDraggingInfo) -> [URL] {
        let options: [NSPasteboard.ReadingOptionKey: Any] = [
            .urlReadingFileURLsOnly: true,
        ]
        return
            sender.draggingPasteboard.readObjects(
                forClasses: [NSURL.self], options: options) as? [URL] ?? []
    }

    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
        return fileURLs(from: sender).isEmpty ? [] : .copy
    }

    override func draggingUpdated(_ sender: NSDraggingInfo) -> NSDragOperation {
        return fileURLs(from: sender).isEmpty ? [] : .copy
    }

    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        let urls = fileURLs(from: sender)
        guard !urls.isEmpty else { return false }
        let point = convert(sender.draggingLocation, from: nil)
        webView?.deliverDroppedFileURLs(urls, at: point)
        return true
    }
}
