import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/post_model.dart';
import '../../data/services/post_service.dart';

// States
abstract class PostState extends Equatable {
  const PostState();

  @override
  List<Object?> get props => [];
}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<PostModel> posts;
  final bool hasMore;

  const PostLoaded({
    required this.posts,
    this.hasMore = true,
  });

  @override
  List<Object?> get props => [posts, hasMore];
}

class PostError extends PostState {
  final String message;

  const PostError(this.message);

  @override
  List<Object?> get props => [message];
}

class PostCubit extends Cubit<PostState> {
  final PostService _postService;
  int _currentPage = 1;
  static const int _postsPerPage = 10;

  PostCubit(this._postService) : super(PostInitial());

  Future<void> loadPosts() async {
    if (state is PostLoading) return;

    try {
      emit(PostLoading());
      _currentPage = 1;

      final posts =
          await _postService.getPosts(_currentPage, limit: _postsPerPage);
      emit(PostLoaded(
        posts: posts,
        hasMore: posts.length >= _postsPerPage,
      ));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  Future<void> loadMorePosts() async {
    if (state is! PostLoaded) return;
    final currentState = state as PostLoaded;
    if (!currentState.hasMore) return;

    try {
      _currentPage++;
      final morePosts =
          await _postService.getPosts(_currentPage, limit: _postsPerPage);

      final allPosts = [...currentState.posts, ...morePosts];
      emit(PostLoaded(
        posts: allPosts,
        hasMore: morePosts.length >= _postsPerPage,
      ));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  void toggleLike(int postId) {
    if (state is! PostLoaded) return;
    final currentState = state as PostLoaded;

    final updatedPosts = currentState.posts.map((post) {
      if (post.id == postId) {
        final newLikeCount = post.isLiked ? post.likes - 1 : post.likes + 1;
        return PostModel(
          id: post.id,
          title: post.title,
          content: post.content,
          author: post.author,
          date: post.date,
          imageUrl: post.imageUrl,
          likes: newLikeCount,
          comments: post.comments,
          isLiked: !post.isLiked,
        );
      }
      return post;
    }).toList();

    emit(PostLoaded(
      posts: updatedPosts,
      hasMore: currentState.hasMore,
    ));
  }

  Future<void> createPost(String title, String content, String imageUrl) async {
    if (state is! PostLoaded) return;
    final currentState = state as PostLoaded;

    try {
      // Simula um novo post
      final newPost = PostModel(
        id: DateTime.now().millisecondsSinceEpoch,
        title: title,
        content: content,
        author: 'Usuário', // TODO: Usar nome do usuário logado
        date: DateTime.now().toIso8601String(),
        imageUrl: imageUrl,
        likes: 0,
        comments: 0,
      );

      final updatedPosts = [newPost, ...currentState.posts];
      emit(PostLoaded(
        posts: updatedPosts,
        hasMore: currentState.hasMore,
      ));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
