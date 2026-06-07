import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../data/models/prayer_log_model.dart';
import '../../repositories/prayer_repository.dart';

class LogPrayerUseCase {
  final PrayerRepository _repository;

  LogPrayerUseCase(this._repository);

  Future<Either<Failure, void>> call(PrayerLogModel log) async {
    try {
      await _repository.logPrayer(log);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
