import 'package:flutter/material.dart';

class ContainerFooter extends StatelessWidget {
  const ContainerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.palette),
          title: Text("Theme"),
          trailing: Icon(Icons.arrow_right),
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text("Settings"),
          trailing: Icon(Icons.arrow_right),
        ),
        ListTile(
          leading: Icon(Icons.logout),
          iconColor: Colors.red,
          textColor: Colors.red,
          title: Text("Logout"),
          trailing: Icon(Icons.arrow_right),
        ),

      ],
    );
  }
}
