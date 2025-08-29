part of 'post_bloc.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object> get props => [];
}

class LoadPosts extends PostEvent {
  final int page;
  final int limit;

  const LoadPosts({
    required this.page,
    required this.limit,
  });

  @override
  List<Object> get props => [page, limit];
}

class LoadPostDetails extends PostEvent {
  final int postId;

  const LoadPostDetails(this.postId);

  @override
  List<Object> get props => [postId];
}
