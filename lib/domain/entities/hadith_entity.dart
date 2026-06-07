class HadithEntity {
  final String id;
  final String collection;
  final String arabicText;
  final String translation;
  final String narrator;
  final String reference;
  final String grade;
  final String book;
  final int hadithNumber;

  const HadithEntity({
    required this.id,
    required this.collection,
    required this.arabicText,
    required this.translation,
    required this.narrator,
    required this.reference,
    required this.grade,
    required this.book,
    required this.hadithNumber,
  });

  HadithEntity copyWith({
    String? id,
    String? collection,
    String? arabicText,
    String? translation,
    String? narrator,
    String? reference,
    String? grade,
    String? book,
    int? hadithNumber,
  }) {
    return HadithEntity(
      id: id ?? this.id,
      collection: collection ?? this.collection,
      arabicText: arabicText ?? this.arabicText,
      translation: translation ?? this.translation,
      narrator: narrator ?? this.narrator,
      reference: reference ?? this.reference,
      grade: grade ?? this.grade,
      book: book ?? this.book,
      hadithNumber: hadithNumber ?? this.hadithNumber,
    );
  }
}
