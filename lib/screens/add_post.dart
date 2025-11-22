import 'package:flutter/material.dart';
import 'package:flutter_application_12/providers/posts_provider.dart';
import 'package:flutter_application_12/screens/home.dart';
import 'package:provider/provider.dart';

class AddPost extends StatelessWidget {
  final int userId;
  AddPost({required this.userId});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controllerr = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text("Add Post"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: controllerr,
              decoration: InputDecoration(
                label: Text("Add new post .. "),
                border: OutlineInputBorder(),
              ),
            ),
        SizedBox(height: 20,),
            Consumer<PostsProvider>(
              builder: (context, provider, child) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    provider.AddPOst(userid: userId, post: controllerr.text);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(userId: userId),
                      ),
                    );
                  },
                  child: Text("Submit"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
