import UIKit
import WebKit

/// Carcasa nativa mínima: un WKWebView que carga la interfaz local de
/// «El Cine de los Guerra» (mismo catálogo verificado de 794 películas
/// que la v1 de Android). El vídeo NO se reproduce en línea dentro de la
/// página: al pulsar Reproducir, iOS abre su reproductor nativo a
/// pantalla completa (AVPlayer), con play/pausa, barra de progreso,
/// AirPlay y audio garantizado — el reproductor nativo de vídeo suena
/// aunque el interruptor de silencio esté puesto (ese interruptor solo
/// silencia WebAudio, no el vídeo HTML5 con controles nativos).
class ViewController: UIViewController, WKNavigationDelegate {

    private var webView: WKWebView!

    override func loadView() {
        let config = WKWebViewConfiguration()
        // false = el vídeo salta al reproductor nativo a pantalla completa.
        config.allowsInlineMediaPlayback = false
        // La reproducción la inicia siempre el usuario con su toque.
        config.mediaTypesRequiringUserActionForPlayback = [.all]
        webView = WKWebView(frame: .zero, configuration: config)
        view = webView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.05, green: 0.05, blue: 0.06, alpha: 1)
        webView.navigationDelegate = self
        webView.scrollView.bounces = true
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 0.05, green: 0.05, blue: 0.06, alpha: 1)

        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "web") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .allButUpsideDown
    }
}
