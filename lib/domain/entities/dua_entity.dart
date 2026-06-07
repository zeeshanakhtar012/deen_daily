class DuaEntity {
  final String id;
  final String category;
  final String arabicText;
  final String transliteration;
  final String translation;
  final String reference;
  final String? audioUrl;
  final int count;

  const DuaEntity({
    required this.id,
    required this.category,
    required this.arabicText,
    required this.transliteration,
    required this.translation,
    required this.reference,
    this.audioUrl,
    this.count = 0,
  });

  DuaEntity copyWith({
    String? id,
    String? category,
    String? arabicText,
    String? transliteration,
    String? translation,
    String? reference,
    String? audioUrl,
    int? count,
  }) {
    return DuaEntity(
      id: id ?? this.id,
      category: category ?? this.category,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      translation: translation ?? this.translation,
      reference: reference ?? this.reference,
      audioUrl: audioUrl ?? this.audioUrl,
      count: count ?? this.count,
    );
  }
}
