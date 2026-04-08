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
    area: '近畿',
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
    area: '近畿',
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
    area: '近畿',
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
    area: '近畿',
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
    area: '近畿',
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
    area: '近畿',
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
  DummyCourseRecord(
    id: 'hokkaido_sunny_nature_1',
    weatherType: 'sunny',
    area: '北海道',
    purposes: ['自然'],
    interests: ['ドライブ', '写真', 'カフェ'],
    title: '富良野ラベンダー街道とパッチワークの路',
    theme: '絶景ドライブ',
    summary: 'のどかな丘陵と農園風景。日帰りならエリアはコンパクトに絞ったプランです。',
    estimatedBudget: 5500,
    estimatedDuration: '約7時間',
    spots: [
      DummySpotRecord(
        name: '展望台・丘陵ドライブ',
        stayMinutes: 90,
        weather: const WeatherInfo(condition: '晴れ', temperature: 21, precipitationChance: 15),
      ),
      DummySpotRecord(
        name: '道の駅カフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(condition: '晴れ', temperature: 22, precipitationChance: 10),
      ),
      DummySpotRecord(
        name: '花畑周辺散策',
        stayMinutes: 70,
        weather: const WeatherInfo(condition: 'くもり', temperature: 20, precipitationChance: 25),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'hokkaido_rainy_gourmet_1',
    weatherType: 'rainy',
    area: '北海道',
    purposes: ['グルメ', 'リフレッシュ'],
    interests: ['カフェ', '水族館・動物'],
    title: '札幌駅直結グルメと屋内水族館',
    theme: '雪国の雨の日も屋内で完結',
    summary: '駅ビル〜地下街でグルメ、その後は屋内施設でゆったり過ごせます。',
    estimatedBudget: 5200,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '駅ビル・デパ地下ランチ',
        stayMinutes: 70,
        weather: const WeatherInfo(condition: '雨', temperature: 16, precipitationChance: 75),
      ),
      DummySpotRecord(
        name: '屋内水族館エリア',
        stayMinutes: 90,
        weather: const WeatherInfo(condition: '雨', temperature: 17, precipitationChance: 80),
      ),
      DummySpotRecord(
        name: 'スイーツカフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(condition: 'くもり', temperature: 17, precipitationChance: 55),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'tohoku_sunny_history_1',
    weatherType: 'sunny',
    area: '東北',
    purposes: ['歴史'],
    interests: ['神社仏閣', '写真', 'ドライブ'],
    title: '平泉〜中尊寺 世界遺産の杜',
    theme: '金色と新緑の歴史散歩',
    summary: '寺域と旧街道をゆったり歩く、文化的濃度の高い日帰りコース。',
    estimatedBudget: 4800,
    estimatedDuration: '約7時間',
    spots: [
      DummySpotRecord(
        name: '中尊寺本堂エリア',
        stayMinutes: 100,
        weather: const WeatherInfo(condition: '晴れ', temperature: 20, precipitationChance: 12),
      ),
      DummySpotRecord(
        name: '毛越寺庭園',
        stayMinutes: 60,
        weather: const WeatherInfo(condition: '晴れ', temperature: 21, precipitationChance: 8),
      ),
      DummySpotRecord(
        name: '駅前旧街道カフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(condition: 'くもり', temperature: 19, precipitationChance: 22),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'tohoku_rainy_onsen_1',
    weatherType: 'rainy',
    area: '東北',
    purposes: ['リフレッシュ'],
    interests: ['温泉', 'カフェ', '建築'],
    title: '仙台・雨の日カルチャーウォーク',
    theme: '屋内美術とカフェ',
    summary: '地下歩行者空間を活かし、雨でも濡れずに美術と喫茶を楽しめます。',
    estimatedBudget: 4500,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '市役所周辺歩行者デッキ',
        stayMinutes: 40,
        weather: const WeatherInfo(condition: '雨', temperature: 17, precipitationChance: 70),
      ),
      DummySpotRecord(
        name: '屋内ギャラリー',
        stayMinutes: 75,
        weather: const WeatherInfo(condition: '雨', temperature: 18, precipitationChance: 78),
      ),
      DummySpotRecord(
        name: '勾配天井カフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(condition: 'くもり', temperature: 18, precipitationChance: 48),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'chubu_sunny_nature_1',
    weatherType: 'sunny',
    area: '中部',
    purposes: ['自然', '体験'],
    interests: ['写真', 'ドライブ', 'カフェ'],
    title: '富士五湖ビューと湖畔カフェ',
    theme: '風の通り抜ける絶景',
    summary: '展望台のち湖畔でゆったり。晴れた日ならではの眺めを意識した滞在配分です。',
    estimatedBudget: 5800,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '展望地点（ドライブ）',
        stayMinutes: 70,
        weather: const WeatherInfo(condition: '晴れ', temperature: 18, precipitationChance: 10),
      ),
      DummySpotRecord(
        name: '湖畔カフェ',
        stayMinutes: 55,
        weather: const WeatherInfo(condition: '晴れ', temperature: 19, precipitationChance: 5),
      ),
      DummySpotRecord(
        name: '森林浴ショートウォーク',
        stayMinutes: 75,
        weather: const WeatherInfo(condition: 'くもり', temperature: 17, precipitationChance: 28),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'chubu_rainy_art_1',
    weatherType: 'rainy',
    area: '中部',
    purposes: ['アート'],
    interests: ['建築', 'カフェ', '買い物'],
    title: '金沢・雨の街角ミュージアム',
    theme: '伝統街並×現代建築',
    summary: '兼六園は秋雨時はサッと見て、屋内の美術と茶寮で過ごすバランス型。',
    estimatedBudget: 5100,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '現代美術館（企画展）',
        stayMinutes: 90,
        weather: const WeatherInfo(condition: '雨', temperature: 19, precipitationChance: 82),
      ),
      DummySpotRecord(
        name: '茶屋街近隣屋内スイーツ',
        stayMinutes: 55,
        weather: const WeatherInfo(condition: '雨', temperature: 19, precipitationChance: 72),
      ),
      DummySpotRecord(
        name: 'クラフト雑貨ショップ',
        stayMinutes: 50,
        weather: const WeatherInfo(condition: 'くもり', temperature: 20, precipitationChance: 50),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'chugoku_sunny_shopping_1',
    weatherType: 'sunny',
    area: '中国',
    purposes: ['買い物'],
    interests: ['カフェ', '写真'],
    title: '広島・平和大通りと駅前散策',
    theme: '路面電車のある街歩き',
    summary: '公園と商業エリアを短距離でつなぐ、食と買い物のバランスプラン。',
    estimatedBudget: 4900,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '記念碑公園周辺',
        stayMinutes: 65,
        weather: const WeatherInfo(condition: '晴れ', temperature: 24, precipitationChance: 8),
      ),
      DummySpotRecord(
        name: '路面電車で移動・商店街',
        stayMinutes: 70,
        weather: const WeatherInfo(condition: '晴れ', temperature: 25, precipitationChance: 5),
      ),
      DummySpotRecord(
        name: 'お好み横丁ライト',
        stayMinutes: 45,
        weather: const WeatherInfo(condition: 'くもり', temperature: 23, precipitationChance: 20),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'chugoku_rainy_history_1',
    weatherType: 'rainy',
    area: '中国',
    purposes: ['歴史'],
    interests: ['神社仏閣', 'カフェ'],
    title: '宮島・雨の参道と燈火の社',
    theme: '潮と霧雨の社叢',
    summary: '雨でも風情は増す。濡れ対策しつつ短時間の参拝と屋内休憩を組み合わせます。',
    estimatedBudget: 5300,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: 'フェリー〜参道（短時間）',
        stayMinutes: 80,
        weather: const WeatherInfo(condition: '雨', temperature: 20, precipitationChance: 85),
      ),
      DummySpotRecord(
        name: '参道沿い甘味処',
        stayMinutes: 40,
        weather: const WeatherInfo(condition: '雨', temperature: 20, precipitationChance: 78),
      ),
      DummySpotRecord(
        name: '文化館ロビー',
        stayMinutes: 55,
        weather: const WeatherInfo(condition: 'くもり', temperature: 21, precipitationChance: 58),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'shikoku_sunny_nature_1',
    weatherType: 'sunny',
    area: '四国',
    purposes: ['自然', 'リフレッシュ'],
    interests: ['ドライブ', '写真', '温泉'],
    title: 'しまなみ海道 島々の光と潮風',
    theme: '瀬戸の島々をゆるり',
    summary: '橋のたもとで海を望み、島カフェで一服。日帰りならルートは短めに。',
    estimatedBudget: 5600,
    estimatedDuration: '約7時間',
    spots: [
      DummySpotRecord(
        name: 'サイクリング・ドライブルート',
        stayMinutes: 80,
        weather: const WeatherInfo(condition: '晴れ', temperature: 22, precipitationChance: 9),
      ),
      DummySpotRecord(
        name: '島カフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(condition: '晴れ', temperature: 23, precipitationChance: 4),
      ),
      DummySpotRecord(
        name: '展望休憩所',
        stayMinutes: 60,
        weather: const WeatherInfo(condition: 'くもり', temperature: 21, precipitationChance: 24),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'shikoku_rainy_gourmet_1',
    weatherType: 'rainy',
    area: '四国',
    purposes: ['グルメ'],
    interests: ['カフェ', '建築'],
    title: '高知・雨の日は鰹とマルシェ',
    theme: '屋台文化と屋内マーケット',
    summary: '弘人（ひろめ）市場イメージで食べ歩きと、駅前商業で雨をしのぎます。',
    estimatedBudget: 4700,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '屋内食の横丁',
        stayMinutes: 70,
        weather: const WeatherInfo(condition: '雨', temperature: 21, precipitationChance: 72),
      ),
      DummySpotRecord(
        name: '駅前デパ地下',
        stayMinutes: 45,
        weather: const WeatherInfo(condition: '雨', temperature: 22, precipitationChance: 65),
      ),
      DummySpotRecord(
        name: '焙煎カフェ',
        stayMinutes: 50,
        weather: const WeatherInfo(condition: 'くもり', temperature: 22, precipitationChance: 46),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kyushu_sunny_animal_1',
    weatherType: 'sunny',
    area: '九州',
    purposes: ['体験'],
    interests: ['水族館・動物', '写真', 'カフェ'],
    title: '福岡海の中道〜水族館と海岸',
    theme: '家族でも一人でも楽しい海辺',
    summary: '屋内施設と砂浜ウォークを組み合わせた、開放的な日中プラン。',
    estimatedBudget: 5400,
    estimatedDuration: '約6時間',
    spots: [
      DummySpotRecord(
        name: '水族館メインイルカ前',
        stayMinutes: 100,
        weather: const WeatherInfo(condition: '晴れ', temperature: 26, precipitationChance: 6),
      ),
      DummySpotRecord(
        name: '海岸遊歩道',
        stayMinutes: 55,
        weather: const WeatherInfo(condition: '晴れ', temperature: 27, precipitationChance: 4),
      ),
      DummySpotRecord(
        name: '海沿いカフェ',
        stayMinutes: 45,
        weather: const WeatherInfo(condition: 'くもり', temperature: 25, precipitationChance: 18),
      ),
    ],
  ),
  DummyCourseRecord(
    id: 'kyushu_rainy_gourmet_1',
    weatherType: 'rainy',
    area: '九州',
    purposes: ['グルメ', '買い物'],
    interests: ['カフェ', '建築'],
    title: '天神・地下街と屋上庭園の晴雨リズム',
    theme: '都市の屋内動線マスター',
    summary: 'デパ地下とキャナルをつなぎ、雨の福岡を迷わず満喫。',
    estimatedBudget: 5000,
    estimatedDuration: '約5時間',
    spots: [
      DummySpotRecord(
        name: '天神地下街ブランチ',
        stayMinutes: 65,
        weather: const WeatherInfo(condition: '雨', temperature: 23, precipitationChance: 68),
      ),
      DummySpotRecord(
        name: '大型書店・雑貨フロア',
        stayMinutes: 60,
        weather: const WeatherInfo(condition: '雨', temperature: 23, precipitationChance: 74),
      ),
      DummySpotRecord(
        name: '屋上庭園カフェ（曇天時）',
        stayMinutes: 40,
        weather: const WeatherInfo(condition: 'くもり', temperature: 24, precipitationChance: 42),
      ),
    ],
  ),
];
