import 'package:flutter/material.dart';

class Todo extends StatefulWidget {
  final String title;
  final String desc;
  final bool done;
  const Todo({
    super.key,
    required this.title,
    required this.desc,
    required this.done,
  });

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> {
  Color color = Colors.red;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
        decoration: BoxDecoration(
          color: widget.done == true ? Colors.green : Colors.red,
          border: Border.all(color: Colors.red),
          borderRadius: BorderRadius.circular(10),
        ),
        // width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                    textScaler: TextScaler.linear(1.2),
                  ),
                  Text(widget.desc),
                ],
              ),
              // IconButton(onPressed: () => {},icon: Icon(Icons.delete))
            ],
            
          ),
        ),
      ),
    );
  }
}
