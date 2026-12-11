class DailyVerse {
  final int dayOfYear;
  final String reference;
  final String text;
  final String theme;

  const DailyVerse({
    required this.dayOfYear,
    required this.reference,
    required this.text,
    required this.theme,
  });

  factory DailyVerse.fromJson(Map<String, dynamic> json) {
    return DailyVerse(
      dayOfYear: json['dayOfYear'] as int,
      reference: json['reference'] as String,
      text: json['text'] as String,
      theme: json['theme'] as String,
    );
  }
}
