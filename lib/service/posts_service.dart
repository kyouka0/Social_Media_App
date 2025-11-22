import 'package:dio/dio.dart';
import 'package:flutter_application_12/models/pots_model.dart';

class PostsService {
  static Dio dio = Dio();
  static Future<PostModel> GetAll() async {
    try {
      Response response = await dio.get(
        "https://socialmediaapi.runasp.net/api/Post",
      );
      return PostModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<PostModel1> AddPost({
    required int userid,
    required String post,
  }) async {
    try {
      Response response = await dio.post(
        "https://socialmediaapi.runasp.net/api/Post",
        data: {"content": post, "userId": userid},
      );
      return PostModel1.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
