import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController

    // Set initial window size
    let windowSize = NSSize(width: 800, height: 800)
    let screenSize = NSScreen.main?.frame ?? .zero
    let windowOrigin = NSPoint(
        x: (screenSize.width - windowSize.width) / 2,
        y: (screenSize.height - windowSize.height) / 2
    )
    self.setFrame(NSRect(origin: windowOrigin, size: windowSize), display: true)
    
    // Set minimum window size
    self.minSize = NSSize(width: 800, height: 800)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
