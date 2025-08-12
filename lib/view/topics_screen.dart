import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../view_model/provider/topics_provider.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {

 void initState(){
   super.initState();
   Provider.of<TopicProvider>(context, listen: false).topicController(context);
 }

  @override
  Widget build(BuildContext context) {
   final webviewprovider = Provider.of<TopicProvider>(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff303030),
          title: Text('Topics', style: TextStyle(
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
