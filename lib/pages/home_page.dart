import 'dart:math';

import 'package:clone_gmail/data/message.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HommePageState();
}

class _HommePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        foregroundColor: Colors.white,
        backgroundColor: Colors.red,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: ListView.builder(
        itemCount: message.length,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {},
            shape: Border(bottom: BorderSide(color: Colors.grey, width: 0.3)),
            isThreeLine: true,
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors
                  .primaries[Random().nextInt(Colors.primaries.length)]
                  .shade200,
              foregroundColor: Colors.black,
              child: Text(message[index]["title"]![0]),
            ),
            title: Text(
              message[index]["title"]!,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              message[index]["body"]!,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  TimeOfDay.fromDateTime(
                    DateTime.parse(message[index]["date"]!.toString()),
                  ).format(context),
                ),
                Icon(Icons.star_outline),
              ],
            ),
          );
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text(
                "Gmail",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                ),
              ),
            ),
            Divider(),
            ListTile(
              onTap: () {},
              leading: Icon(Icons.all_inbox),
              title: Text("All Inboxes"),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.inbox), title: Text("Primary")),
            Divider(),
            ListTile(
              leading: Icon(Icons.group_outlined),
              title: Text("Social"),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.discount_outlined),
              title: Text("Promotions"),
              trailing: Chip(
                label: Text("99+ new"),
                backgroundColor: Colors.lightGreen,
              ),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.star_outline), title: Text("Starred")),
            Divider(),
            ListTile(leading: Icon(Icons.access_time), title: Text("Snoozed")),
            Divider(),
            ListTile(
              leading: Icon(Icons.label_important_outline),
              title: Text("important"),
              trailing: Text("3"),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.send), title: Text("sent")),
            Divider(),
            ListTile(
              leading: Icon(Icons.schedule_send_outlined),
              title: Text("Shedule"),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.outbond_outlined),
              title: Text("Outbox"),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.inbox),
              title: Text("Drafts"),
              trailing: Text("99+"),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.info_outline), title: Text("Spam")),
            Divider(),
            ListTile(leading: Icon(Icons.delete_outline), title: Text("Trash")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        child: Icon(Icons.edit),
        onPressed: () {},
      ),
    );
  }
}
