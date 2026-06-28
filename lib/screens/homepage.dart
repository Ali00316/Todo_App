import 'package:flutter/material.dart';
import 'package:simple_todo_app/widgets/todo_card.dart';
import 'package:simple_todo_app/widgets/user_input.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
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
          UserInput(),
          SizedBox(height: 10,),
          TodoCard()
        ],
      ),
    );
  }
}
