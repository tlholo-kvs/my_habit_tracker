// You will be able to see your items in a list format, with the progress of each item being tracked. This will be a visual representation of your progress over time.

import 'package:flutter/material.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
       body: const Center(
        child: Row(
          children: ListView.builder(
            itemCount: todoItens.count,
            itemBuilder: (context, index){
              return ListTile(
                leading: 
                title: Text(todoItens[index]),
                
              )
            }
          )
        )
      )
    );
  }
}