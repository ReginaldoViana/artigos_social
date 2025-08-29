import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/comment_model.dart';

// States
abstract class CommentState extends Equatable {
  const CommentState();

  @override
  List<Object?> get props => [];
}

class CommentInitial extends CommentState {}

class CommentLoading extends CommentState {}

class CommentLoaded extends CommentState {
  final List<CommentModel> comments;

  const CommentLoaded({required this.comments});

  @override
  List<Object?> get props => [comments];
}

class CommentError extends CommentState {
  final String message;

  const CommentError(this.message);

  @override
  List<Object?> get props => [message];
}

// Cubit
class CommentCubit extends Cubit<CommentState> {
  CommentCubit() : super(CommentInitial());

  Future<void> loadComments(int postId) async {
    try {
      emit(CommentLoading());

      // TODO: Carregar comentários do banco de dados
      await Future.delayed(const Duration(seconds: 1));
      final comments = [
        CommentModel(
          id: 1,
          postId: postId,
          author: 'João',
          content: 'Ótimo artigo!',
          date: DateTime.now().toString(),
        ),
        CommentModel(
          id: 2,
          postId: postId,
          author: 'Maria',
          content: 'Muito interessante!',
          date: DateTime.now().toString(),
        ),
      ];

      emit(CommentLoaded(comments: comments));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }

  Future<void> addComment(int postId, String content) async {
    try {
      if (state is! CommentLoaded) return;
      final currentState = state as CommentLoaded;

      final newComment = CommentModel(
        id: DateTime.now().millisecondsSinceEpoch,
        postId: postId,
        author: 'Usuário', // TODO: Usar nome do usuário logado
        content: content,
        date: DateTime.now().toString(),
      );

      final updatedComments = [newComment, ...currentState.comments];
      emit(CommentLoaded(comments: updatedComments));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }
}
