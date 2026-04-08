import '../models/weather_info.dart';

/// Raw template used to build [CoursePlan] with outfit text applied in [CourseService].
class DummyCourseRecord {
  const DummyCourseRecord({
    required this.id,
    required this.weatherType,
    required this.area,
    required this.purposes,
    required this.interests,
    required this.title,
    required this.theme,
    required this.summary,
    required this.estimatedBudget,
    required this.estimatedDuration,
    required this.spots,
  });

  final String id;
  final String weatherType;
  final String area;
  final List<String> purposes;
  final List<String> interests;
  final String title;
  final String theme;
  final String summary;
  final int estimatedBudget;
  final String estimatedDuration;
  final List<DummySpotRecord> spots;
}

class DummySpotRecord {
  const DummySpotRecord({
    required this.name,
    required this.stayMinutes,
    required this.weather,
  });

  final String name;
  final int stayMinutes;
  final WeatherInfo weather;
}

/// MVP dummy catalog. Filter by area / purpose / interest / budget in [CourseService].
final List<DummyCourseRecord> kDummyCourses = [
  DummyCourseRecord(
    id: 'kansai_sunny_nature_1',
    weatherType: 'sunny',
    area: '関西',
    purposes: ['自然'],
    interests: ['写真', 'カフェ'],
    title: '京都北山ハイクと川床カフェ',
    theme: '屋外散策 × 癒し',
    summary: '森林浴と川沿いのカフェで、日帰りでも非日常感を味わえるコース。',
    estimatedBudget: 4500,
    estimatedDuration: '約7時間',
    spots: [
      DummySpotRecord(
        name: '高雄エリア散策（清滝周辺）',
        stayMinutes: 120,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 22,
          precipitationChance: 10,
        ),
      ),
      DummySpotRecord(
        name: '山麓のカフェ',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 23,
          precipitationChance: 5,
        ),
      ),
      DummySpotRecord(
        name: '嵐山 渡月橋周辺',
        stayMinutes: 90,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 21,
          precipitationChance: 20,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kansai_rainy_nature_1',
    weatherType: 'rainy',
    area: '関西',
    purposes: ['自然'],
    interests: ['カフェ', '建築'],
    title: '雨の日の温室とガラス建築めぐり',
    theme: '屋内中心の緑と光',
    summary: '屋外歩行を抑え、屋内でも自然を感じられるスポットを組み合わせました。',
    estimatedBudget: 4200,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '植物園の温室',
        stayMinutes: 90,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 18,
          precipitationChance: 80,
        ),
      ),
      DummySpotRecord(
        name: '駅ビル内カフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 19,
          precipitationChance: 55,
        ),
      ),
      DummySpotRecord(
        name: '美術館ロビー＆ショップ',
        stayMinutes: 75,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 18,
          precipitationChance: 70,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kansai_sunny_art_1',
    weatherType: 'sunny',
    area: '関西',
    purposes: ['アート'],
    interests: ['建築', '写真', 'カフェ'],
    title: '大阪・中之島アートウォーク',
    theme: '水辺と美術・建築',
    summary: '屋外彫刻と近代建築、カフェを短距離で回る都会型コース。',
    estimatedBudget: 3800,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '中之島公園エリア',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 24,
          precipitationChance: 5,
        ),
      ),
      DummySpotRecord(
        name: '美術館（常設展）',
        stayMinutes: 90,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 23,
          precipitationChance: 10,
        ),
      ),
      DummySpotRecord(
        name: 'リバーサイドカフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 22,
          precipitationChance: 25,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kansai_rainy_art_1',
    weatherType: 'rainy',
    area: '関西',
    purposes: ['アート'],
    interests: ['カフェ', '建築'],
    title: '京都・雨の美術館デー',
    theme: '屋内アートと喫茶',
    summary: '移動は地下通路を意識し、濡れにくい動線でアートを楽しみます。',
    estimatedBudget: 4000,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '国立近代美術館分館エリア',
        stayMinutes: 100,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 17,
          precipitationChance: 85,
        ),
      ),
      DummySpotRecord(
        name: '地下街カフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 18,
          precipitationChance: 75,
        ),
      ),
      DummySpotRecord(
        name: 'ギャラリー＆ショップ',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 18,
          precipitationChance: 50,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kansai_sunny_gourmet_1',
    weatherType: 'sunny',
    area: '関西',
    purposes: ['グルメ'],
    interests: ['カフェ', '写真'],
    title: '大阪・市場と商店街グルメ散歩',
    theme: '食べ歩きと街歩き',
    summary: '市場の朝活から商店街まで、晴天向けの歩行多めプラン。',
    estimatedBudget: 5000,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '市場エリア（軽食）',
        stayMinutes: 75,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 25,
          precipitationChance: 5,
        ),
      ),
      DummySpotRecord(
        name: '商店街ランチ',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 26,
          precipitationChance: 0,
        ),
      ),
      DummySpotRecord(
        name: 'カフェ休憩',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 24,
          precipitationChance: 15,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kansai_rainy_gourmet_1',
    weatherType: 'rainy',
    area: '関西',
    purposes: ['グルメ'],
    interests: ['カフェ'],
    title: '雨の日デパ地下と横丁グルメ',
    theme: '屋内で完結する食の旅',
    summary: 'デパ地下と屋内フードホール中心。濡れずに満腹まで楽しめます。',
    estimatedBudget: 4800,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: 'デパ地下テイスティング',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 20,
          precipitationChance: 70,
        ),
      ),
      DummySpotRecord(
        name: '屋内横丁で軽食',
        stayMinutes: 50,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 20,
          precipitationChance: 65,
        ),
      ),
      DummySpotRecord(
        name: 'ショッピングモールカフェ',
        stayMinutes: 40,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 21,
          precipitationChance: 45,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kanto_sunny_shopping_1',
    weatherType: 'sunny',
    area: '関東',
    purposes: ['買い物'],
    interests: ['カフェ', '写真'],
    title: '下北沢〜代々木公園プチ散策',
    theme: '古着と公園の休日',
    summary: '古着屋巡りのあと、公園で休憩するバランス型コース。',
    estimatedBudget: 6000,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '下北沢エリア（古着・雑貨）',
        stayMinutes: 120,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 23,
          precipitationChance: 10,
        ),
      ),
      DummySpotRecord(
        name: '代々木公園ピクニックエリア',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 24,
          precipitationChance: 5,
        ),
      ),
      DummySpotRecord(
        name: '駅近カフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 22,
          precipitationChance: 20,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kanto_rainy_shopping_1',
    weatherType: 'rainy',
    area: '関東',
    purposes: ['買い物'],
    interests: ['カフェ', '建築'],
    title: '有楽町〜丸の内 屋内ショッピング',
    theme: '駅直結で雨よけ',
    summary: '地下連絡通路を活用し、ショッピングとカフェを屋内で完結。',
    estimatedBudget: 6500,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '大型商業施設（ファッション）',
        stayMinutes: 90,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 19,
          precipitationChance: 75,
        ),
      ),
      DummySpotRecord(
        name: '駅ビルカフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 19,
          precipitationChance: 80,
        ),
      ),
      DummySpotRecord(
        name: '書店・雑貨フロア',
        stayMinutes: 60,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 20,
          precipitationChance: 55,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kanto_sunny_art_1',
    weatherType: 'sunny',
    area: '関東',
    purposes: ['アート'],
    interests: ['建築', '写真'],
    title: '豊洲〜お台場 水辺と現代アート',
    theme: '海風と展示',
    summary: '屋外歩行と屋内展示を組み合わせた、開放感のあるプラン。',
    estimatedBudget: 5500,
    estimatedDuration: '約7時間',
    spots: [
      DummySpotRecord(
        name: 'チームラボ周辺エリア（屋外散策）',
        stayMinutes: 90,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 22,
          precipitationChance: 15,
        ),
      ),
      DummySpotRecord(
        name: '屋内アート施設',
        stayMinutes: 100,
        weather: const WeatherInfo(
          condition: '晴れ',
          temperature: 23,
          precipitationChance: 10,
        ),
      ),
      DummySpotRecord(
        name: 'ショッピングモール展望',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 21,
          precipitationChance: 30,
        ),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kanto_rainy_art_1',
    weatherType: 'rainy',
    area: '関東',
    purposes: ['アート'],
    interests: ['カフェ'],
    title: '六本木〜乃木坂 美術館ハシゴ',
    theme: '雨の日の美術館巡り',
    summary: '地下鉄移動中心。屋内展示とカフェでゆったり過ごせます。',
    estimatedBudget: 5200,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '大型美術館（企画展）',
        stayMinutes: 120,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 18,
          precipitationChance: 85,
        ),
      ),
      DummySpotRecord(
        name: '近隣ギャラリー',
        stayMinutes: 45,
        weather: const WeatherInfo(
          condition: '雨',
          temperature: 18,
          precipitationChance: 70,
        ),
      ),
      DummySpotRecord(
        name: 'ロビーラウンジカフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(
          condition: 'くもり',
          temperature: 19,
          precipitationChance: 50,
        ),
      ),
    ],
  ),
];
