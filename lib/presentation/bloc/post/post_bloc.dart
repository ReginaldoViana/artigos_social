import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/repositories.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository postRepository;

  PostBloc({required this.postRepository}) : super(PostInitial()) {
    on<LoadPosts>(_onLoadPosts);
    on<LoadPostDetails>(_onLoadPostDetails);
  }

  Future<void> _onLoadPosts(
    LoadPosts event,
    Emitter<PostState> emit,
  ) async {
    if (event.page == 1) {
      emit(PostLoading());
    } else {
      emit(PostLoadingMore());
    }

    final result = await postRepository.getPosts(event.page, event.limit);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (posts) {
        if (event.page == 1) {
          emit(PostsLoaded(
              posts: posts, hasReachedMax: posts.length < event.limit));
        } else {
          final currentState = state as PostsLoaded;
          emit(
            PostsLoaded(
              posts: [...currentState.posts, ...posts],
              hasReachedMax: posts.length < event.limit,
            ),
          );
        }
      },
    );
  }

  Future<void> _onLoadPostDetails(
    LoadPostDetails event,
    Emitter<PostState> emit,
  ) async {
    emit(PostLoading());
    final result = await postRepository.getPostDetails(event.postId);
    result.fold(
      (failure) => emit(PostError(failure.message)),
      (post) => emit(PostDetailsLoaded(post)),
    );
  }
}
