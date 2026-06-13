// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class Student extends StatelessWidget {
  const Student({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white38,
      appBar: AppBar(title: Center(child: Text("Student directory",style: TextStyle(color: Colors.white),),),backgroundColor: const Color.fromARGB(255, 63, 87, 181),),floatingActionButton: FloatingActionButton(onPressed: () {
        
      },child: Icon(Icons.add),backgroundColor: Colors.teal,),
        
        
        );
      
    
  }
}
