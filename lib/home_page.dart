import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List students = [];

  @override
  void initState() {
    super.initState();
    loadAttendanceData();
  }

  Future<void> loadAttendanceData() async {
    String jsonString =
    await rootBundle.loadString(
      'lib/data/assets.json',
    );

    List<dynamic> data =
    jsonDecode(jsonString);

    setState(() {
      students = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student Attendance",
        ),
        backgroundColor: Colors.blue,
      ),
      body: students.isEmpty
          ? const Center(
        child:
        CircularProgressIndicator(),
      )
          : ListView.builder(
        itemCount: students.length,
        itemBuilder:
            (context, index) {
          final student =
          students[index];

          return Card(
            margin:
            const EdgeInsets.all(
              10,
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  student["id"]
                      .toString(),
                ),
              ),
              title: Text(
                student["name"],
              ),
              subtitle: Text(
                "Department: ${student["department"]}",
              ),
              trailing: Text(
                "${student["attendance"]}%",
                style:
                const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}