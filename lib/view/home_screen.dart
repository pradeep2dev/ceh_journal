import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../view_model/provider/home_provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState(){
    super.initState();
    Provider.of<HomeProvider>(context, listen: false).HomeController();
  }


  @override
  Widget build(BuildContext context) {
    final webviewprovider = Provider.of<HomeProvider>(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff303030),
          title: Text('CEH Journal', style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
          leading: IconButton(onPressed: (){
            webviewprovider.controller.goBack();
          }, icon: Icon(Icons.arrow_back, color: Colors.white,)),


        ),
        body: Stack(
          children: <Widget> [
            WebViewWidget(
              controller: webviewprovider.controller,
            ),
            if (webviewprovider.isLoading)
              Center(
                child: CircularProgressIndicator(),
              ),
          ]

        )

    );
  }
}
