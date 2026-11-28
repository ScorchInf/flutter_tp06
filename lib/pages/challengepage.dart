import 'package:flutter/material.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Challengepage extends StatelessWidget {
  const Challengepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Challenge"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 2),
    );
  }
}
