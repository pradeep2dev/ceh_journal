import 'package:cehjournal/routes/app_routes.dart';
import 'package:cehjournal/view_model/provider/home_provider.dart';
import 'package:cehjournal/view_model/provider/issues_provider.dart';
import 'package:cehjournal/view_model/provider/library_provider.dart';
import 'package:cehjournal/view_model/provider/news_provider.dart';
import 'package:cehjournal/view_model/provider/pdfview_provider.dart';
import 'package:cehjournal/view_model/provider/topics_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => HomeProvider()),
      ChangeNotifierProvider(create: (_) => IssueProvider()),
      ChangeNotifierProvider(create: (_) => NewsProvider()),
      ChangeNotifierProvider(create: (_) => TopicProvider()),
      ChangeNotifierProvider(create: (_) => LibraryProvider()),
      ChangeNotifierProvider(create: (_) => PdfProvider()),
    ],
    child: MyApp(),
    )

  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      title: 'CEH Journal',
      debugShowCheckedModeBanner: false,


      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xff1E77C9))
      ),
    );
  }
}
