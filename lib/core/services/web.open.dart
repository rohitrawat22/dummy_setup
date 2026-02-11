import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class CommonWebView extends StatefulWidget {
  final String url;
  final String? title;
  final bool showAppBar;

  const CommonWebView({
    super.key,
    required this.url,
    this.title,
    this.showAppBar = true,
  });

  @override
  State<CommonWebView> createState() => _CommonWebViewState();
}

class _CommonWebViewState extends State<CommonWebView> {
  InAppWebViewController? _webViewController;
  double _progress = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(widget.title ?? ''),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () async {
                  if (await _webViewController?.canGoBack() ?? false) {
                    _webViewController?.goBack();
                  } else {
                    Navigator.pop(context);
                  }
                },
              ),
            )
          : null,
      body: Column(
        children: [
          if (_progress < 1) LinearProgressIndicator(value: _progress),
          Expanded(
            child: InAppWebView(
              initialUrlRequest: URLRequest(url: WebUri(widget.url)),
              initialSettings: InAppWebViewSettings(
                javaScriptEnabled: true,
                domStorageEnabled: true,
                useShouldOverrideUrlLoading: true,
                mediaPlaybackRequiresUserGesture: false,
              ),

              onWebViewCreated: (controller) {
                _webViewController = controller;
              },

              shouldOverrideUrlLoading: (controller, navigationAction) async {
                final uri = navigationAction.request.url;

                if (uri == null) {
                  return NavigationActionPolicy.CANCEL;
                }

                // Allow all http/https links
                if (uri.scheme == "http" || uri.scheme == "https") {
                  return NavigationActionPolicy.ALLOW;
                }

                // Block other schemes (intent:, tel:, etc.)
                return NavigationActionPolicy.CANCEL;
              },

              onProgressChanged: (controller, progress) {
                setState(() {
                  _progress = progress / 100;
                });
              },

              onLoadError: (controller, url, code, message) {
                debugPrint("WebView Error: $message");
              },
            ),
          ),
        ],
      ),
    );
  }
}
