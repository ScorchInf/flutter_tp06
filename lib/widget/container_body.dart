import 'package:flutter/material.dart';
import 'package:projektp6/pages/Historypage.dart';
import 'package:projektp6/pages/Progressionpage.dart';
import 'package:projektp6/pages/inventorypage.dart';

class ContainerBody extends StatelessWidget {
  const ContainerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.auto_graph),
          title: Text("Characther Progression"),
          trailing: Icon(Icons.arrow_right),
          onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> const Progressionpage()));
          },
        ),
        ListTile(
          leading: Icon(Icons.history),
          title: Text("History"),
          trailing: Icon(Icons.arrow_right),
          onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> const Historypage()));
          },
        ),
        ListTile(
          leading: Icon(Icons.shopping_bag_rounded),
          title: Text("Inventory"),
          trailing: Icon(Icons.arrow_right),
          onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> const Inventorypage()));
          },
        ),
      ],
    );

  }
}
