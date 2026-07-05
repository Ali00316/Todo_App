import 'package:flutter/material.dart';

class TodoCard extends StatefulWidget {
  final int id;
  final String title;
  final DateTime creationDate;
  bool isChecked;
  final Function insertFunction;
  final Function deleteFunction;
  TodoCard(
      {required this.id,
        required this.title,
        required this.creationDate,
        required this.isChecked,
        required this.insertFunction,
        required this.deleteFunction,
        Key? key})
      : super(key: key);

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
            child: Checkbox(
                value: widget.isChecked,
                onChanged: (bool? value){
                  setState(() {
                    widget.isChecked = value!;
                  });
                }),
          ),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(widget.title,style: TextStyle(
              fontWeight: FontWeight.bold
            ),),
            const SizedBox(height: 5,),
            Text(widget.creationDate.toString(),style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8F8F8F)
            ),)
          ],)

          ),
          IconButton(onPressed: (){}, icon: Icon(Icons.close))
        ],
      ),
    );
  }
}
