class FaqEntry {
  final String question;
  final String answer;

  FaqEntry({required this.question, required this.answer});

  factory FaqEntry.fromMap(Map<String, dynamic> map) {
    return FaqEntry(
      question: map['question'] ?? '',
      answer: map['answer'] ?? '',
    );
  }
}
