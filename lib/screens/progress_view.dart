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