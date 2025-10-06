import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Phonename extends StatefulWidget {
  const Phonename({super.key});

  @override
  State<Phonename> createState() => _PhonenameState();
}

class _PhonenameState extends State<Phonename> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  void _addphone() {
    FirebaseFirestore.instance.collection("Phone name").add({
      "phone name": _controller.text,
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Enter phone name",
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter name";
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: InkWell(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        _addphone();
                      }
                    },
                    child: Container(
                      height: 50,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Done",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("Phone name")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return CircularProgressIndicator();
                  } else if (snapshot.data!.docs.isEmpty) {
                    return Text("No name");
                  } else
                    return ListView(
                      children: snapshot.data!.docs.map((e) {
                        final data = e.data() as Map<String, dynamic>;
                        return ListTile(
                          title: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(data["phone name"]),
                              IconButton(
                                onPressed: () {
                                },
                                icon: Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection("Phone name")
                                      .doc(e.id)
                                      .delete();
                                  setState(() {});
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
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
