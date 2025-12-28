import 'package:flutter_bloc/flutter_bloc.dart';

import 'post_event.dart';
import 'post_state.dart';
import '../data/post_repository.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc(this.repository) : super(PostInitial()) {
    on<FetchPosts>(_onFetchPosts);
    on<AddPost>(_onAddPost);
    on<UpdatePost>(_onUpdatePost);
    on<DeletePost>(_onDeletePost);
  }

  Future<void> _onFetchPosts(
      FetchPosts event, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      final posts = await repository.getPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  Future<void> _onAddPost(
      AddPost event, Emitter<PostState> emit) async {
    await repository.createPost(event.post);
    add(FetchPosts());
  }

  Future<void> _onUpdatePost(
      UpdatePost event, Emitter<PostState> emit) async {
    await repository.updatePost(event.id, event.post);
    add(FetchPosts());
  }

  Future<void> _onDeletePost(
      DeletePost event, Emitter<PostState> emit) async {
    await repository.deletePost(event.id);
    add(FetchPosts());
  }
}
