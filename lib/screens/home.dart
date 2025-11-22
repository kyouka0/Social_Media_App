import 'package:flutter/material.dart';
import 'package:flutter_application_12/providers/posts_provider.dart';
import 'package:flutter_application_12/screens/add_post.dart';
import 'package:flutter_application_12/widgets/on_post.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final int userId;
  const HomePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostsProvider>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          title: Text("Posts Page"),
          centerTitle: true,
          actions: [
            GestureDetector(
              onTap: () {
                context.read<PostsProvider>().GetAll();
              },
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Icon(Icons.refresh),
              ),
            ),
          ],
        ),
        body: Consumer<PostsProvider>(
          builder: (context, provider, child) {
            var list = provider.postlist?.posts;

            if (list == null) {
              provider.GetAll();
              return Center(child: CircularProgressIndicator());
            } else {
              return ListView.builder(
                itemCount: provider.postlist?.posts.length,
                itemBuilder: (context, index) {
                  return OnePost(model: list[index]);
                },
              );
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddPost(userId: userId)),
            );
          },
          child: Icon(Icons.post_add),
        ),
      ),
    );
  }
}
