import '../models/weather_info.dart';

/// Rule-based outfit hints (仕様 13.2).
class OutfitAdviceService {
  const OutfitAdviceService();

  /// Per-spot advice from [weather] and course context.
  String forSpot(
    WeatherInfo weather, {
    required bool isSunnyCourse,
    required int totalStayMinutes,
    required int spotCount,
  }) {
    final parts = <String>[];

    if (weather.temperature < 20) {
      parts.add('薄手の上着推奨');
    }
    if (weather.precipitationChance >= 50) {
      parts.add('折りたたみ傘があると安心');
    }
    final walkHeavy = totalStayMinutes >= 240 || spotCount >= 4;
    if (walkHeavy) {
      parts.add('歩きやすい靴推奨');
    }
    final sunnyLike =
        weather.condition.contains('晴') && weather.precipitationChance < 40;
    if (isSunnyCourse && sunnyLike && weather.temperature >= 22) {
      parts.add('日差し対策があるとよい');
    }

    if (parts.isEmpty) {
      return 'この地点は快適に過ごしやすそうです';
    }
    return parts.join('／');
  }

  String forCourse({
    required bool isSunnyCourse,
    required int totalStayMinutes,
    required int spotCount,
    required double avgPrecip,
    required int minTemp,
  }) {
    final parts = <String>[];
    if (minTemp < 19) {
      parts.add('一日を通して体温調整しやすい服装がおすすめ');
    }
    if (avgPrecip >= 50) {
      parts.add('降水が強めの想定のため、防水アイテムの用意を');
    }
    if (!isSunnyCourse) {
      parts.add('屋内移動が多いので、脱ぎ着しやすい服があると便利');
    } else if (totalStayMinutes >= 300) {
      parts.add('歩行が長めなので軽装＋歩きやすい靴が安心');
    }
    if (parts.isEmpty) {
      return 'その日の体調に合わせて調整してください';
    }
    return '${parts.join('。')}。';
  }
}
