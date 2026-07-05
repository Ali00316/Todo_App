import 'package:flutter/material.dart';
import 'package:simple_todo_app/models/db_model.dart';
import 'package:simple_todo_app/widgets/todo_card.dart';
import 'package:simple_todo_app/widgets/todo_list.dart';
import 'package:simple_todo_app/widgets/user_input.dart';

import '../models/todo_model.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  var db = DatabaseConnect();
  void addItem(Todo todo) async{
    await db.insertTodo(todo);
    setState(() {

    });
  }
  void deleteTodo(Todo todo) async{
    await db.deleteTodo(todo as int);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5EBFF),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Todo App',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold),),
        centerTitle: true,),
      body: Column(

        children: [
          Todolist(insertFunction: addItem, deleteFunction: deleteTodo),
          //TodoCard(),
          SizedBox(height: 10,),
          UserInput(insertFunction: addItem,)
        ],
      ),
    );
  }
}
