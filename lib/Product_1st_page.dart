import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/Product_add.dart';
import 'package:flutter/material.dart';

class Product1stPage extends StatefulWidget {
  const Product1stPage({super.key});

  @override
  State<Product1stPage> createState() => _Product1stPageState();
}

class _Product1stPageState extends State<Product1stPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: Center(child: Text("Products",style: TextStyle(fontWeight: FontWeight.bold,),)),
          bottom: TabBar(unselectedLabelColor: Colors.black, labelColor: Colors.black,
            tabs: [
              Tab(text: "Vegetables", icon: Icon(Icons.eco)),
              Tab(text: "Fruits", icon: Icon(Icons.local_grocery_store)),
              Tab(text: "Grocery", icon: Icon(Icons.shopping_basket)),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: TabBarView(
                children: [
                  StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection("Product")
                        .where("Product type", isEqualTo: "Vegetables")
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.data!.docs.isEmpty) {
                        return const Center(
                          child: Text("No products added yet"),
                        );
                      } else {
                        return ListView(
                          children: snapshot.data!.docs.map((document) {
                            final data =
                                document.data() as Map<String, dynamic>;
                            return ListTile(
                              title: Text(
                                data['Product name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              subtitle: Text(
                                "Price: ₹${data['Product price']} | Category: ${data['Product type']}",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w100,
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }
                    },
                  ),
                  StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection("Product")
                        .where("Product type", isEqualTo: "Fruits")
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.data!.docs.isEmpty) {
                        return const Center(
                          child: Text("No products added yet"),
                        );
                      } else {
                        return ListView(
                          children: snapshot.data!.docs.map((document) {
                            final data =
                                document.data() as Map<String, dynamic>;
                            return ListTile(
                              title: Text(
                                data['Product name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              subtitle: Text(
                                "Price: ₹${data['Product price']} | Category: ${data['Product type']}",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w100,
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }
                    },
                  ),
                  StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection("Product")
                        .where("Product type", isEqualTo: "Grocery")
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.data!.docs.isEmpty) {
                        return const Center(
                          child: Text("No products added yet"),
                        );
                      } else {
                        return ListView(
                          children: snapshot.data!.docs.map((document) {
                            final data =
                                document.data() as Map<String, dynamic>;
                            return ListTile(
                              title: Text(
                                data['Product name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              subtitle: Row(
                                children: [
                                  Text(
                                    "Price: ₹${data['Product price']} "
                                    "| Category: ${data['Product type']}",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w100,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProductAdd()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  "Add Product",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
