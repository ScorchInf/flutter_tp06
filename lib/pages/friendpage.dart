import 'package:flutter/material.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Friendpage extends StatelessWidget {
  const Friendpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Friends"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 3),
    );
  }
}
