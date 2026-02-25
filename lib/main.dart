import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'TodoViewModel.dart';
import 'Todopage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const TodoPage(),
      ),
    );
  }
}

