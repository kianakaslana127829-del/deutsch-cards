import SwiftUI
import WebKit

struct ContentView: View {
    var body: some View {
        LocalWebView(fileName: "index")
            .ignoresSafeArea()
    }
}

struct LocalWebView: UIViewRepresentable {
    let fileName: String

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        config.preferences.javaScriptEnabled = true
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.bounces = false
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let url = Bundle.main.url(forResource: fileName, withExtension: "html") {
            uiView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
    }
}

@main
struct DeutschCardsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}