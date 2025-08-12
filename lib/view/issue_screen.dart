import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../view_model/provider/home_provider.dart';
import '../view_model/provider/issues_provider.dart';

class IssueScreen extends StatefulWidget {
  const IssueScreen({super.key});

  @override
  State<IssueScreen> createState() => _IssueScreenState();
}

class _IssueScreenState extends State<IssueScreen> {

  void initState(){
    super.initState();
    Provider.of<IssueProvider>(context, listen: false).issuesController();
  }


  @override
  Widget build(BuildContext context) {
    final webviewprovider = Provider.of<IssueProvider>(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff303030),
          title: Text('Issues', style: TextStyle(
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
            )

        ],
      )
    );
  }
}
