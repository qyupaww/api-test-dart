import 'package:http/http.dart' as http;
import 'post.dart';
import 'dart:convert';

Future<List<Post>> fetchPostLists() async {
  final api = 'https://jsonplaceholder.typicode.com/posts';

  final response = await http.get(Uri.parse(api));

  if (response.statusCode == 200) {
    final decode = json.decode(response.body);

    List<Post> posts = (decode as List)
        .map((post) => Post.fromJson(post))
        .toList();
    return posts;
  } else {
    return [];
  }
}
