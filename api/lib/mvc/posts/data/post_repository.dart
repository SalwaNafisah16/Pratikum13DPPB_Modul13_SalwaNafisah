import '../../../core/dio_client.dart';
import 'post_model.dart';

class PostRepository {
  final DioClient client;

  PostRepository(this.client);

  Future<List<PostModel>> getPosts() async {
    final response = await client.get('/posts');
    final List data = response.data['data'];
    return data.map((e) => PostModel.fromJson(e)).toList();
  }

  Future<void> createPost(PostModel post) async {
    await client.post('/posts', data: post.toJson());
  }

  Future<void> updatePost(int id, PostModel post) async {
    await client.put('/posts/$id', data: post.toJson());
  }

  Future<void> deletePost(int id) async {
    await client.delete('/posts/$id');
  }
}
