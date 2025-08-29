import '../../core/network/dio_client.dart';

abstract class PostRemoteDataSource {
  Future<List<Map<String, dynamic>>> getPosts(int page, int limit);
  Future<Map<String, dynamic>> getPostDetails(int id);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final DioClient dioClient;

  PostRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<Map<String, dynamic>>> getPosts(int page, int limit) async {
    final response = await dioClient.get('/posts?_page=$page&_limit=$limit');
    return List<Map<String, dynamic>>.from(response.data);
  }

  @override
  Future<Map<String, dynamic>> getPostDetails(int id) async {
    final response = await dioClient.get('/posts/$id');
    return Map<String, dynamic>.from(response.data);
  }
}
