import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViews extends StatelessWidget{
  final String url;
  WebViews(this.url);
  late  var controller=WebViewController()..setJavaScriptMode(JavaScriptMode.unrestricted)..
  loadRequest(Uri.parse(url));
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body: WebViewWidget(controller: controller),
    );
  }
}