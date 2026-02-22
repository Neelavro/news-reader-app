import 'package:assessment_task/injection_container.dart' as di;
import 'package:assessment_task/presentation/screens/login_screen.dart';
import 'package:assessment_task/provider/auth_provider.dart';
import 'package:assessment_task/provider/news_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => di.sl<AuthProvider>()..usecase = di.sl(),
        ),
        ChangeNotifierProvider<NewsProvider>(
          create: (_) => di.sl<NewsProvider>()..usecase = di.sl(),
        ),
      ],
      child: MaterialApp(
        title: 'News Reader',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: AppRouter.login,
      ),
    );
  }
}