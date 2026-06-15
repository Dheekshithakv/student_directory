// ignore_for_file: empty_catches, non_constant_identifier_names, use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> Addstudent(
  String name,
  String rollno,
  String course,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("Datas").add({
      "Name": name,
      "Roll No": rollno,
      "Course": course,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Student added successfully")));
  } catch (e) {
    print(e);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> Getstudents() {
  return FirebaseFirestore.instance.collection("Datas").snapshots();
}

Future<void> Deletestudent(String id, BuildContext context) async {
  try {
    await FirebaseFirestore.instance.collection("Datas").doc(id).delete();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Student data removed successfully")),
    );
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Future<void> Updatestudent(
  String name,
  String rollno,
  String course,
  String id,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("Datas").doc(id).update({
      "Name": name,
      "Roll No": rollno,
      "Course": course,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Student updated successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
