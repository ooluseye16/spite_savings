class Annoyance {
  final String id;
  final String source; // Who/what annoyed you
  final double amount;
  final DateTime timestamp;
  final String? note;

  Annoyance({
    required this.id,
    required this.source,
    required this.amount,
    required this.timestamp,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'source': source,
      'amount': amount,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }

  factory Annoyance.fromJson(Map<String, dynamic> json) {
    return Annoyance(
      id: json['id'],
      source: json['source'],
      amount: json['amount'],
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
    );
  }
}
