import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice_app/providers/task_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final TextEditingController controller =
        TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Completed: ${provider.completedTaskCount}",
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter task",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                context
                    .read<TaskProvider>()
                    .addTask(value);

                controller.clear();
              },
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                context
                    .read<TaskProvider>()
                    .addTask(controller.text);

                controller.clear();
              },
              child: Text("Add Task"),
            ),

            SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: provider.tasks.length,
                itemBuilder: (context, index) {
                  final task =
                      provider.tasks[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration:
                              task.completed
                                  ? TextDecoration
                                      .lineThrough
                                  : null,
                        ),
                      ),

                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (value) {
                          context
                              .read<TaskProvider>()
                              .toggleTask(
                                  index,
                                  value!,
                              );
                        },
                      ),

                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          context
                              .read<TaskProvider>()
                              .removeTask(
                                  index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}