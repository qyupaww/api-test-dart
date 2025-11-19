import 'package:fetch_api_dart/fetch_api_dart.dart';

void main() async {
  final result = await fetchPostLists();

  for (var post in result) {
    print("post-${post.id} : ${post.title}");
  }
}
