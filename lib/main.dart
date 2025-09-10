import 'package:flutter/material.dart';
import 'package:mefn_note_app/router/on_generate_route.dart';
import 'package:mefn_note_app/ui/home_page.dart';
import 'package:mefn_note_app/ui/sign_in_page.dart';
import 'package:mefn_note_app/ui/sign_up_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      onGenerateRoute: OnGenerateRoute.route,
      routes: {
      '/' : (context) => HomePage()
      },
        // home: SignUpPage(),
    );
  }
}
