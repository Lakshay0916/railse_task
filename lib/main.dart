import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_intern/provider/task_provider.dart';
import 'package:task_intern/screen/task_list_screen.dart';


void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const TaskListScreen(),
      ),
    );
  }
}
