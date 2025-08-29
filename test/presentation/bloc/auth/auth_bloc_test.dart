import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:artigos_social/core/error/failures.dart';
import 'package:artigos_social/domain/entities/entities.dart';
import 'package:artigos_social/domain/repositories/repositories.dart';
import 'package:artigos_social/presentation/bloc/auth/auth_bloc.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late AuthBloc bloc;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    bloc = AuthBloc(authRepository: mockAuthRepository);
    registerFallbackValue('email@test.com');
    registerFallbackValue('password123');
  });

  tearDown(() {
    bloc.close();
  });

  const tUser = User(
    id: 1,
    name: 'Test User',
    email: 'test@example.com',
    photoUrl: 'https://example.com/photo.jpg',
    age: 25,
    interests: ['Flutter', 'Dart'],
    postsCount: 5,
  );

  group('AuthBloc', () {
    test('initial state should be AuthInitial', () {
      expect(bloc.state, equals(AuthInitial()));
    });
  });
}
