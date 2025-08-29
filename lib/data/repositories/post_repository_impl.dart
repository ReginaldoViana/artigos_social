import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/post_remote_data_source.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Post>>> getPosts(int page, int limit) async {
    try {
      final result = await remoteDataSource.getPosts(page, limit);
      final posts = result
          .map((map) => Post(
                id: map['id'],
                userId: map['userId'],
                title: map['title'],
                body: map['body'],
              ))
          .toList();
      return Right(posts);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Post>> getPostDetails(int id) async {
    try {
      final map = await remoteDataSource.getPostDetails(id);
      final post = Post(
        id: map['id'],
        userId: map['userId'],
        title: map['title'],
        body: map['body'],
      );
      return Right(post);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
