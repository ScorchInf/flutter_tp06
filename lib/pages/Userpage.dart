import 'package:flutter/material.dart';
import 'package:projektp6/widget/container_body.dart';
import 'package:projektp6/widget/container_footer.dart';
import 'package:projektp6/widget/container_header.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Userpage extends StatelessWidget {
  const Userpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 4),
      body:SingleChildScrollView(
        child: Column(
          children: [
            ContainerHeader(),
            Divider(height: 15, thickness: 2,),
            ContainerBody(),
            Divider(height: 15, thickness: 2,),
            ContainerFooter(),
          ],
        ),
      ),
    );
  }
}
