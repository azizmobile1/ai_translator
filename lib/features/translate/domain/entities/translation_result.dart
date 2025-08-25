class TranslationResult {
  final String translation;
  final String pronunciation;
  final String explanation;
  final List<String> examples;

  const TranslationResult({
    required this.translation,
    required this.pronunciation,
    required this.explanation,
    required this.examples,
  });
}
