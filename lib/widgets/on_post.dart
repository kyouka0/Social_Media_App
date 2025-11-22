import 'package:flutter/material.dart';
import 'package:flutter_application_12/models/pots_model.dart';

class OnePost extends StatelessWidget {
  final Post model;
  const OnePost({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(model.content),
      subtitle: Text(model.name),
      trailing: Column(children: [Icon(Icons.delete), Text(model.createdAt)]),
    );
  }
}
