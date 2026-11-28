import 'package:flutter/material.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Missionpage extends StatelessWidget {
  const Missionpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mission"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 1),
    );
  }
}
