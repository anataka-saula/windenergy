
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:windenergy/features/data/repositories/authentication_repository_impl.dart';
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class MockDbService extends Mock implements DbService {}

void main() {
  late MockDbService mockDbService;
  late AuthenticationRepositoryImpl authenticationRepositoryImpl;

  setUp(() {
    mockDbService = MockDbService();

    authenticationRepositoryImpl =
        AuthenticationRepositoryImpl(dbService: mockDbService);
  });

  group("signIn", () {
    test("should return Success", () async {
      const email = "test@test.com";
      const password = "pass";

      when(
        () => mockDbService.signIn(
          email: email,
          password: password,
        ),
      ).thenAnswer((_) async => Success());

      final result = await authenticationRepositoryImpl.signIn(
        email: email,
        password: password,
      );

      expect(result, isA<Success>());
      verify(
        () => mockDbService.signIn(
          email: email,
          password: password,
        ),
      ).called(1);
    });

    test("should return Error", () async {
      const email = "test@test.com";
      const password = "pass";

      when(
        () => mockDbService.signIn(
          email: email,
          password: password,
        ),
      ).thenThrow(ServerException());

      final result = await authenticationRepositoryImpl.signIn(
        email: email,
        password: password,
      );

      expect(result, isA<Error>());
    });
  });

  group("signUp", () {
    test("should return Success", () async {
      const email = "test@test.com";
      const fullName = "test";
      const password = "pass";

      when(
        () => mockDbService.signUp(
          email: email,
          fullName: fullName,
          password: password,
        ),
      ).thenAnswer((_) async => Success());

      final result = await authenticationRepositoryImpl.signUp(
        email: email,
        fullName: fullName,
        password: password,
      );

      expect(result, isA<Success>());
      verify(
        () => mockDbService.signUp(
          email: email,
          fullName: fullName,
          password: password,
        ),
      ).called(1);
    });

    test("should return Error", () async {
      const email = "test@test.com";
      const fullName = "test";
      const password = "pass";

      when(
        () => mockDbService.signUp(
          email: email,
          fullName: fullName,
          password: password,
        ),
      ).thenThrow(ServerException());

      final result = await authenticationRepositoryImpl.signUp(
        email: email,
        fullName: fullName,
        password: password,
      );

      expect(result, isA<Error>());
    });
  });

  group("signOut", () {
    test("should return Success", () async {
      when(
        () => mockDbService.signOut(),
      ).thenAnswer((_) async => Success());

      final result = await authenticationRepositoryImpl.signOut();

      expect(result, isA<Success>());

      verify(() => mockDbService.signOut()).called(1);
    });

    test("should return Error", () async {
      when(
        () => mockDbService.signOut(),
      ).thenThrow(ServerException());

      final result = await authenticationRepositoryImpl.signOut();

      expect(result, isA<Error>());
    });
  });
}
