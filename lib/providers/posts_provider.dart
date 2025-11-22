import 'package:flutter/material.dart';
import 'package:flutter_application_12/models/pots_model.dart';
import 'package:flutter_application_12/service/posts_service.dart';

class PostsProvider extends ChangeNotifier {
  PostModel? postlist;
  PostModel1? postModel1;
  Future<void> GetAll() async {
    postlist = await PostsService.GetAll();
    notifyListeners();
  }

  Future<void> AddPOst({required int userid, required String post}) async {
    postModel1 = await PostsService.AddPost(post: post, userid: userid);
    notifyListeners();
  }
}
