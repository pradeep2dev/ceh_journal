import 'package:cehjournal/view/pdfviewer_screen.dart';
import 'package:go_router/go_router.dart';

import '../view/home_screen.dart';
import '../view/issue_screen.dart';
import '../view/library_screen.dart';
import '../view/news_screen.dart';
import '../view/splash_screen.dart';
import '../view/topics_screen.dart';
import '../widgets/bottomnavbar_screen.dart';

final GoRouter router = GoRouter(

    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
          path: '/bottomnavbar',
          name: 'bottomnavbar',
          builder: (context, state) => const BottomnavbarScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/issue',
        name: 'issue',
        builder: (context, state) => const IssueScreen(),
      ),
      GoRoute(
        path: '/library',
        name: 'library',
        builder: (context, state) => const LibraryScreen(),
      ),
      GoRoute(
        path: '/news',
        name: 'news',
        builder: (context, state) => const NewsScreen(),
      ),
      GoRoute(
        path: '/topics',
        name: 'topics',
        builder: (context, state) => const TopicsScreen(),
      ),
      GoRoute(
        path: '/pdfview',
        name: 'pdfview',
        builder: (context, state) {
          final args = state.extra as Map<String, String>;
          return PdfViewerScreen(
            path: args['path']!,
            title: args['title']!,
          );
        },
      ),

    ]
);