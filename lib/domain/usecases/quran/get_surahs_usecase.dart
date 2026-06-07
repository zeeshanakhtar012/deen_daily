import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../data/models/quran_model.dart';
import '../../repositories/quran_repository.dart';

class GetSurahsUseCase {
  final QuranRepository _repository;

  GetSurahsUseCase(this._repository);

  Future<Either<Failure, List<QuranSurahModel>>> call() async {
    try {
      final result = await _repository.getSurahList();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
