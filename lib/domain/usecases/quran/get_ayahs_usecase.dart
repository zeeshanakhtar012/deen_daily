import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../data/models/quran_model.dart';
import '../../repositories/quran_repository.dart';

class GetAyahsUseCase {
  final QuranRepository _repository;

  GetAyahsUseCase(this._repository);

  Future<Either<Failure, List<QuranAyahModel>>> call(int surahNumber) async {
    try {
      final result = await _repository.getSurahAyahs(surahNumber);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
