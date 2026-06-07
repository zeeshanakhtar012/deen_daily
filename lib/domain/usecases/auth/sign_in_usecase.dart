import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository _repository;

  SignInUseCase(this._repository);

  Future<Either<Failure, UserCredential>> call(String email, String password) async {
    try {
      final result = await _repository.signInWithEmail(email, password);
      if (result != null) {
        return Right(result);
      }
      return Left(AuthFailure('Sign in returned null'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
