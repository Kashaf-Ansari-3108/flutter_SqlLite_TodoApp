import 'package:flutter/material.dart';
import 'package:todo_app/data/local/db_helper.dart';
import 'package:todo_app/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    DbHelper db = DbHelper.getInstance;
    return MaterialApp(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
