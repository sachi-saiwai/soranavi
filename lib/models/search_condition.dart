class SearchCondition {
  const SearchCondition({
    required this.purposes,
    required this.interests,
    required this.area,
    required this.date,
    required this.departure,
    required this.budget,
  });

  final List<String> purposes;
  final List<String> interests;
  final String area;
  final String date;
  final String departure;
  final int budget;

  Map<String, dynamic> toJson() => {
        'purposes': purposes,
        'interests': interests,
        'area': area,
        'date': date,
        'departure': departure,
        'budget': budget,
      };

  factory SearchCondition.fromJson(Map<String, dynamic> json) {
    return SearchCondition(
      purposes: List<String>.from(json['purposes'] as List<dynamic>? ?? []),
      interests: List<String>.from(json['interests'] as List<dynamic>? ?? []),
      area: json['area'] as String? ?? '',
      date: json['date'] as String? ?? '',
      departure: json['departure'] as String? ?? '',
      budget: json['budget'] as int? ?? 0,
    );
  }

  String summaryLine() {
    final p = purposes.join('・');
    final i = interests.isEmpty ? '—' : interests.join('・');
    return '$area／$p／$i／¥$budget';
  }
}
