import 'package:flutter/material.dart';
import 'package:taskflow/models/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController taskController = TextEditingController();

  List<TaskModel> tasks = [];

  void addTask() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add New Task'),
          content: TextField(
            controller: taskController,
            decoration: InputDecoration(hintText: 'Enter your task'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks.add(TaskModel(title: taskController.text));
                });
                taskController.clear();
                Navigator.pop(context);
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Taskel'))),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Today', style: TextStyle(fontSize: 18, fontWeight: .bold)),
              IconButton(icon: Icon(Icons.add), onPressed: addTask),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: ((context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: tasks[index].isComplete,
                    onChanged: (value) {
                      setState(() {
                        tasks[index].isComplete = value!;
                      });
                    },
                  ),

                  title: Text(
                    tasks[index].title,
                    style: TextStyle(
                      decoration: tasks[index].isComplete
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        tasks.removeAt(index);
                      });
                    },
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
