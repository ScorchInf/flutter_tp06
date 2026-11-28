import 'package:flutter/material.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 0),
    );
  }
}
