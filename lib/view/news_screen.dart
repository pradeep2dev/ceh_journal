import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../view_model/provider/home_provider.dart';
import '../view_model/provider/news_provider.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState(){
    super.initState();
    Provider.of<NewsProvider>(context, listen: false).newsController();
  }

  @override
  Widget build(BuildContext context) {
    final webviewprovider = Provider.of<NewsProvider>(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff303030),
          title: Text('News', style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
          leading: IconButton(onPressed: (){
            webviewprovider.controller.goBack();
          }, icon: Icon(Icons.arrow_back, color: Colors.white,)),


        ),
      body: Stack(
        children: <Widget>[
          WebViewWidget(
              controller: webviewprovider.controller
          ),
          if(webviewprovider.isLoading)
            Center(
              child: CircularProgressIndicator(),
            ),
        ]
      )
    );
  }
}
