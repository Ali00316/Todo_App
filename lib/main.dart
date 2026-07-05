import 'package:flutter/material.dart';
import 'package:simple_todo_app/screens/homepage.dart';
import './models/todo_model.dart';
import './models/db_model.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  var db = DatabaseConnect();
  await db.insertTodo(Todo(id: 1, title: 'My first data', creationDate: DateTime.now(), isChecked: false));
  //print(await db.getTodo());
  runApp(const MyApp());
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Homepage(),
    );
  }
}

