import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../data/models/prayer_log_model.dart';
import '../../repositories/prayer_repository.dart';

class GetPrayerTimesUseCase {
  final PrayerRepository _repository;

  GetPrayerTimesUseCase(this._repository);

  Future<Either<Failure, List<PrayerLogModel>>> call(DateTime date) async {
    try {
      final result = await _repository.getLogsForDate(date);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
