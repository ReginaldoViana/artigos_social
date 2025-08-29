part of 'post_bloc.dart';

abstract class PostState extends Equatable {
  const PostState();

  @override
  List<Object> get props => [];
}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoadingMore extends PostState {}

class PostsLoaded extends PostState {
  final List<Post> posts;
  final bool hasReachedMax;

  const PostsLoaded({
    required this.posts,
    required this.hasReachedMax,
  });

  @override
  List<Object> get props => [posts, hasReachedMax];
}

class PostDetailsLoaded extends PostState {
  final Post post;

  const PostDetailsLoaded(this.post);

  @override
  List<Object> get props => [post];
}

class PostError extends PostState {
  final String message;

  const PostError(this.message);

  @override
  List<Object> get props => [message];
}
