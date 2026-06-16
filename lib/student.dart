// ignore_for_file: sort_child_properties_last

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:student_directory/service.dart';

class Student extends StatefulWidget {
  @override
  State<Student> createState() => _StudentState();
}

class _StudentState extends State<Student> {
  TextEditingController name = TextEditingController();

  TextEditingController rollno = TextEditingController();

  TextEditingController course = TextEditingController();

  void Editbox(DocumentSnapshot doc) {
    name.text = doc["Name"];
    rollno.text = doc["Roll No"];
    course.text = doc["Course"];
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          children: [
            Text(
              "UPDATE STUDENT INFO",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                backgroundColor: Colors.indigo,
              ),
            ),
            TextField(
              controller: name,
              decoration: InputDecoration(
                hintText: "Student name",
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: rollno,
              decoration: InputDecoration(
                hintText: "Roll No",
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: course,
              decoration: InputDecoration(
                hintText: "Course",
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Addstudent(name.text, rollno.text, course.text, context);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(300, 60),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              child: Text(
                "Update",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Getstudents(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: Text("No Data"));
          }
          final data = snapshot.data!.docs;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return ListTile(tileColor: Colors.white,iconColor: Colors.indigo,
                title: Text(data[index]["Name"]),
                subtitle: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    Text(data[index]["Roll No"]),
                    Text(data[index]["Course"]),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: .min,
                  children: [
                    IconButton(
                      onPressed: () {
                        Editbox(data[index]);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () {
                        Deletestudent(data[index].id, context);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      backgroundColor: Colors.white38,
      appBar: AppBar(
        title: Center(
          child: Text(
            "Student directory",
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 63, 87, 181),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add Student"),
                content: Column(
                  mainAxisSize: .min,
                  children: [
                    TextField(
                      controller: name,
                      decoration: InputDecoration(
                        hintText: "Student name",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: rollno,
                      decoration: InputDecoration(
                        hintText: "Roll No",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 20),

                    TextField(
                      controller: course,
                      decoration: InputDecoration(
                        hintText: "Course",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Addstudent(
                          name.text,
                          rollno.text,
                          course.text,
                          context,
                        );name.clear();
                        rollno.clear();
                        course.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(300, 60),
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.black,
                      ),
                      child: Text("Add"),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.black,
      ),
    );
  }
}
