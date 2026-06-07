class QuranSurahEntity {
  final int number;
  final String name;
  final String englishName;
  final String englishNameTranslation;
  final int numberOfAyahs;
  final String revelationType;

  const QuranSurahEntity({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
  });

  QuranSurahEntity copyWith({
    int? number,
    String? name,
    String? englishName,
    String? englishNameTranslation,
    int? numberOfAyahs,
    String? revelationType,
  }) {
    return QuranSurahEntity(
      number: number ?? this.number,
      name: name ?? this.name,
      englishName: englishName ?? this.englishName,
      englishNameTranslation: englishNameTranslation ?? this.englishNameTranslation,
      numberOfAyahs: numberOfAyahs ?? this.numberOfAyahs,
      revelationType: revelationType ?? this.revelationType,
    );
  }
}

class QuranAyahEntity {
  final int number;
  final String text;
  final int numberInSurah;
  final int juz;
  final int page;
  final String translation;

  const QuranAyahEntity({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.page,
    required this.translation,
  });

  QuranAyahEntity copyWith({
    int? number,
    String? text,
    int? numberInSurah,
    int? juz,
    int? page,
    String? translation,
  }) {
    return QuranAyahEntity(
      number: number ?? this.number,
      text: text ?? this.text,
      numberInSurah: numberInSurah ?? this.numberInSurah,
      juz: juz ?? this.juz,
      page: page ?? this.page,
      translation: translation ?? this.translation,
    );
  }
}
