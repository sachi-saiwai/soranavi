class TravelLeg {
  const TravelLeg({
    required this.mode,
    required this.from,
    required this.to,
    required this.minutes,
    required this.costYen,
    required this.distanceKm,
    required this.note,
    required this.googleMapsUrl,
  });

  /// `transit` / `walking` / `driving` (MVP uses `transit`)
  final String mode;
  final String from;
  final String to;
  final int minutes;
  final int costYen;
  /// Straight-line estimate. Null for unknown (e.g. free-text departure).
  final double? distanceKm;
  final String note;
  final String googleMapsUrl;

  Map<String, dynamic> toJson() => {
        'mode': mode,
        'from': from,
        'to': to,
        'minutes': minutes,
        'costYen': costYen,
        'distanceKm': distanceKm,
        'note': note,
        'googleMapsUrl': googleMapsUrl,
      };

  factory TravelLeg.fromJson(Map<String, dynamic> json) {
    return TravelLeg(
      mode: json['mode'] as String? ?? 'transit',
      from: json['from'] as String? ?? '',
      to: json['to'] as String? ?? '',
      minutes: json['minutes'] as int? ?? 0,
      costYen: json['costYen'] as int? ?? 0,
      distanceKm: (json['distanceKm'] as num?)?.toDouble(),
      note: json['note'] as String? ?? '',
      googleMapsUrl: json['googleMapsUrl'] as String? ?? '',
    );
  }
}

