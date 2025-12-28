import 'package:equatable/equatable.dart';
import '../data/post_model.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object?> get props => [];
}

class FetchPosts extends PostEvent {}

class AddPost extends PostEvent {
  final PostModel post;

  const AddPost(this.post);

  @override
  List<Object?> get props => [post];
}

class UpdatePost extends PostEvent {
  final int id;
  final PostModel post;

  const UpdatePost(this.id, this.post);

  @override
  List<Object?> get props => [id, post];
}

class DeletePost extends PostEvent {
  final int id;

  const DeletePost(this.id);

  @override
  List<Object?> get props => [id];
}
