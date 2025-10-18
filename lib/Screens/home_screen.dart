import 'package:flutter/material.dart';
import 'package:my_todo_list/models/todo_model.dart';
import 'package:my_todo_list/widgets/todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TodoModel> todos = [];
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TODO LIST'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 450,
              child: ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () => setState(() {
                    todos[index].check = !todos[index].check;
                  }),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Todo(
                        title: todos[index].title,
                        desc: todos[index].desc,
                        done: todos[index].check,
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            todos.removeAt(index);
                          });
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
                shrinkWrap: true,
              ),
            ),
            Container(
              decoration: BoxDecoration(border: Border.all()),
              padding: EdgeInsets.all(2),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: "Todo"),
                    controller: title,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Desc"),
                    controller: desc,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (title.text.isNotEmpty && desc.text.isNotEmpty) {
                          todos.add(TodoModel(title.text, desc.text, false));
                          title.text = "";
                          desc.text = "";
                          
                          // print(todos.toString());
                        }
                      });
                    },
                    child: Text('Add todo'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
