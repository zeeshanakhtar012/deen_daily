import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository _repository;

  SignUpUseCase(this._repository);

  Future<Either<Failure, UserCredential>> call(String email, String password, String name) async {
    try {
      final result = await _repository.signUpWithEmail(email, password, name);
      if (result != null) {
        return Right(result);
      }
      return Left(AuthFailure('Sign up returned null'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
