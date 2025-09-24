import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:on_news/shared/styles/app_theme.dart';

import 'modules/home/home_layout.dart';
import 'observe.dart';

void main() {
  Bloc.observer = MyBlocObserver();

runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: LayOut.routname,
      routes: {
        LayOut.routname: (context) => LayOut(),
      },
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
    );
  }
}
