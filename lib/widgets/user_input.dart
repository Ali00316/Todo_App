import 'package:flutter/material.dart';

class UserInput extends StatefulWidget {

  const UserInput({super.key});

  @override
  State<UserInput> createState() => _UserInputState();
}

class _UserInputState extends State<UserInput> {
  var texController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffDAB5ff),
      padding: EdgeInsets.symmetric(horizontal: 5,vertical: 8),
      child: Row(
        children: [
          Expanded(child: Container(

            padding: EdgeInsets.symmetric(horizontal: 5),
            child: TextField(
              controller: texController,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Add new Todo'
              ),

            ),
          )),
          SizedBox(width: 10,),
          GestureDetector(
            onTap: (){},
            child: Container(
              color: Colors.blue,
              padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15),
              child: Text('Add',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            ),

          )
        ],
      ),
    );
  }
}
