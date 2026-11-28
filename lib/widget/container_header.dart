import 'package:flutter/material.dart';
import 'package:projektp6/pages/editprofile.dart';
import 'package:projektp6/pages/notificationspage.dart';

class ContainerHeader extends StatelessWidget {
  const ContainerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 75,
          backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYEmiaUXGER-bAwjp2Y8EokQsFEBYBq1KfMXh8IX2Zgg&s=10"),
        ),
        SizedBox(width: 16,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Farhan audityo salman",
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
            Text("scorchinferno634@gmail.com",
            style: TextStyle(fontSize: 15),),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context)=> const Editprofile()));
                  },
                ),
                IconButton(
                  icon: Icon(Icons.notifications),
                  onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context)=> const Notificationspage()));
                  },
                ),
              ],
            )
          ],
        ))
      ],
    );
  }
}
