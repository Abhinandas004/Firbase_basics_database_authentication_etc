import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/Add_todo_items.dart';
import 'package:firebase_project/Update_todo.dart';
import 'package:flutter/material.dart';

class StudyTodoWithFfirebase extends StatefulWidget {
  const StudyTodoWithFfirebase({super.key});

  @override
  State<StudyTodoWithFfirebase> createState() => _StudyTodoWithFfirebaseState();
}

class _StudyTodoWithFfirebaseState extends State<StudyTodoWithFfirebase> {
  Future<List<Map<String, dynamic>>> fetchdata() async {
    final snapshot = await FirebaseFirestore.instance.collection("Todo").get();

    return snapshot.docs.map((doc) {
      return {
        "id": doc.id,
        "name": doc["name"],
        "description": doc["Description"],
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Todolist()),
          );
        },
        child: Icon(Icons.add, size: 30),
      ),
      appBar: AppBar(title: Text('Todo')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchdata(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator()); // ⏳ loading
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}")); // ❌ error
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No tasks found")); // 📭 empty
          }

          final tododata = snapshot.data!;

          return ListView.builder(
            itemCount: tododata.length,
            itemBuilder: (context, index) {
              final task = tododata[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 100,
                    width: 380,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 30,
                            top: 10,
                            right: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                task["name"] ?? "nodata",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 100),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => UpdateTodo(ID:task["id"],Name: task["name"] ,Dis: task["description"]),
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.edit),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: IconButton(
                                  onPressed: () async {
                                    await FirebaseFirestore.instance
                                        .collection("Todo")
                                        .doc(task["id"])
                                        .delete();
                                    setState(() {}); // ✅ refresh list
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30, right: 10),
                          child: Text(
                            task["description"] ?? "",
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
