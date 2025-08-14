import 'package:flutter/material.dart';
import 'package:project_week1/loginpage.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> dummyData = [
      "Item 1",
      "Item 2",
      "Item 3",
      "Item 4",
      "Item 5",
      "Item 6",
      "Item 7",
      "Item 8",
      "Item 9",
      "Item 10",
      "Item 11",
      "Item 12",
      "Item 13",
      "item 14",
      
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor:(Color(0xFF0F2027)),
        title: const Text("Home"),foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false, 
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
         Color(0xFF0F2027),
         Color(0xFF1B2E35),
         Color(0xFF203A43),
         Color(0xFF2B4A55),
         Color(0xFF2C5364),
         Color(0xFF2c5364)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: dummyData.length,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white.withOpacity(0.8),
              child: ListTile(
                leading: const Icon(Icons.list),
                title: Text(dummyData[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}
