import 'package:flutter/material.dart';

import '../../shared/lunara/lunara_colors.dart';

class ZodiacSignData {
  final String id;
  final String nameVi;
  final String nameEn;
  final String symbol;
  final String dateRange;
  final String element;
  final String ruler;
  final String quality;
  final String luckyColor;
  final String luckyNumber;
  final String luckyHour;
  final String tagline;
  final String dailyMessage;
  final String mythology;
  final List<String> traits;
  final String strengths;
  final String cautions;
  final int loveScore;
  final int workScore;
  final int moneyScore;
  final int healthScore;
  final int familyScore;

  const ZodiacSignData({
    required this.id,
    required this.nameVi,
    required this.nameEn,
    required this.symbol,
    required this.dateRange,
    required this.element,
    required this.ruler,
    required this.quality,
    required this.luckyColor,
    required this.luckyNumber,
    required this.luckyHour,
    required this.tagline,
    required this.dailyMessage,
    required this.mythology,
    required this.traits,
    required this.strengths,
    required this.cautions,
    required this.loveScore,
    required this.workScore,
    required this.moneyScore,
    required this.healthScore,
    required this.familyScore,
  });
}

class TarotCardData {
  final int index;
  final String numeral;
  final String nameEn;
  final String nameVi;
  final String suit; // 'major', 'wands', 'cups', 'swords', 'pentacles'
  final String suitVi;
  final String symbol;
  final List<String> keywords;
  final String message;
  final String advice;

  const TarotCardData({
    required this.index,
    required this.numeral,
    required this.nameEn,
    required this.nameVi,
    required this.suit,
    required this.suitVi,
    required this.symbol,
    required this.keywords,
    required this.message,
    required this.advice,
  });
}

class TarotSpreadData {
  final String id;
  final String badge;
  final String title;
  final String subtitle;
  final int cardCount;
  final List<String> slotLabels;
  final IconData icon;
  final Color accent;

  const TarotSpreadData({
    required this.id,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.cardCount,
    required this.slotLabels,
    required this.icon,
    required this.accent,
  });
}

class PalmLineReading {
  final String id;
  final String shortLabel;
  final String title;
  final String subtitle;
  final String shapeBadge;
  final String feature;
  final String description;
  final String strength;
  final String advice;
  final Color color;

  const PalmLineReading({
    required this.id,
    required this.shortLabel,
    required this.title,
    required this.subtitle,
    required this.shapeBadge,
    required this.feature,
    required this.description,
    required this.strength,
    required this.advice,
    required this.color,
  });
}

class ConstellationData {
  final String nameVi;
  final String nameEn;
  final String subtitle;
  final String brightestStar;
  final String bestSeason;
  final String description;

  const ConstellationData({
    required this.nameVi,
    required this.nameEn,
    required this.subtitle,
    required this.brightestStar,
    required this.bestSeason,
    required this.description,
  });
}

class LunaraMockData {
  LunaraMockData._();

  static const List<ZodiacSignData> zodiacSigns = [
    ZodiacSignData(
      id: 'pisces',
      nameVi: 'Song Ngư',
      nameEn: 'Pisces',
      symbol: '♓',
      dateRange: '19/02 – 20/03',
      element: 'Nước',
      ruler: 'Sao Hải Vương',
      quality: 'Linh hoạt',
      luckyColor: 'Tím sương & Bạc',
      luckyNumber: '07',
      luckyHour: '19h – 21h',
      tagline: 'Đôi cánh lấp lánh giữa lòng đại dương huyền diệu',
      dailyMessage:
          'Trực giác của bạn hôm nay đặc biệt trong trẻo. Một cuộc trò chuyện nhẹ nhàng vào buổi chiều có thể gợi mở hướng đi mới cho điều bạn đang trăn trở.',
      mythology:
          'Trong thần thoại Hy Lạp, Song Ngư gắn với câu chuyện nữ thần Aphrodite và con trai Eros hóa thành đôi cá bơi xuôi dòng sông Euphrates, nối với nhau bằng sợi dây ánh sao để không bao giờ lạc mất nhau.',
      traits: ['Trực giác nhạy bén', 'Giàu lòng trắc ẩn', 'Mơ mộng', 'Nghệ sĩ'],
      strengths: 'Thấu cảm sâu sắc, sáng tạo tự nhiên, dịu dàng và biết lắng nghe.',
      cautions: 'Đôi khi dễ bị cảm xúc chi phối hoặc ngại nói lời từ chối.',
      loveScore: 90,
      workScore: 80,
      moneyScore: 72,
      healthScore: 84,
      familyScore: 88,
    ),
    ZodiacSignData(
      id: 'aries',
      nameVi: 'Bạch Dương',
      nameEn: 'Aries',
      symbol: '♈',
      dateRange: '21/03 – 19/04',
      element: 'Lửa',
      ruler: 'Sao Hỏa',
      quality: 'Thống lĩnh',
      luckyColor: 'Đỏ san hô',
      luckyNumber: '09',
      luckyHour: '09h – 11h',
      tagline: 'Ngọn lửa tiên phong thắp sáng mọi hành trình mới',
      dailyMessage:
          'Nguồn năng lượng chủ động giúp bạn giải quyết nhanh những việc tồn đọng. Hãy giữ nhịp thở chậm trước khi đưa ra quyết định lớn.',
      mythology:
          'Bạch Dương gắn liền với chú cừu lông vàng Chrysomallos đã cứu hai anh em Phrixus và Helle, trở thành biểu tượng của lòng can đảm.',
      traits: ['Nhiệt huyết', 'Quyết đoán', 'Chân thành', 'Tiên phong'],
      strengths: 'Dám nghĩ dám làm, truyền cảm hứng và luôn sẵn sàng bảo vệ người thân.',
      cautions: 'Dễ nóng vội khi mọi thứ diễn ra chậm hơn kỳ vọng.',
      loveScore: 82,
      workScore: 92,
      moneyScore: 78,
      healthScore: 88,
      familyScore: 79,
    ),
    ZodiacSignData(
      id: 'taurus',
      nameVi: 'Kim Ngưu',
      nameEn: 'Taurus',
      symbol: '♉',
      dateRange: '20/04 – 20/05',
      element: 'Đất',
      ruler: 'Sao Kim',
      quality: 'Kiên định',
      luckyColor: 'Xanh ngọc bích',
      luckyNumber: '06',
      luckyHour: '15h – 17h',
      tagline: 'Sự tĩnh lặng bền bỉ tạo nên giá trị vĩnh cửu',
      dailyMessage:
          'Hôm nay rất thích hợp để chăm chút không gian sống và sắp xếp lại kế hoạch tài chính theo nhịp điệu an toàn của bạn.',
      mythology:
          'Biểu trưng cho chú bò trắng hùng mạnh của thần Zeus, đại diện cho vẻ đẹp trù phú, nghệ thuật và sức mạnh điềm tĩnh.',
      traits: ['Bền bỉ', 'Tinh tế', 'Đáng tin cậy', 'Yêu cái đẹp'],
      strengths: 'Kiên nhẫn, gu thẩm mỹ tốt và luôn giữ lời hứa.',
      cautions: 'Đôi khi quá thận trọng với những thay đổi bất ngờ.',
      loveScore: 86,
      workScore: 84,
      moneyScore: 91,
      healthScore: 85,
      familyScore: 90,
    ),
    ZodiacSignData(
      id: 'gemini',
      nameVi: 'Song Tử',
      nameEn: 'Gemini',
      symbol: '♊',
      dateRange: '21/05 – 20/06',
      element: 'Khí',
      ruler: 'Sao Thủy',
      quality: 'Linh hoạt',
      luckyColor: 'Vàng ánh trăng',
      luckyNumber: '05',
      luckyHour: '10h – 12h',
      tagline: 'Làn gió thông minh mang theo ngàn ý tưởng mới',
      dailyMessage:
          'Khả năng kết nối và diễn đạt của bạn tỏa sáng. Một tin nhắn bất ngờ có thể mở ra cơ hội hợp tác thú vị.',
      mythology:
          'Cặp song sinh Castor và Pollux đại diện cho tình thân gắn bó và sự linh hoạt giữa hai thế giới.',
      traits: ['Hoạt ngôn', 'Tò mò', 'Linh hoạt', 'Sáng tạo'],
      strengths: 'Thích nghi nhanh, giao tiếp duyên dáng và giàu ý tưởng.',
      cautions: 'Dễ phân tán năng lượng khi ôm đồm quá nhiều việc cùng lúc.',
      loveScore: 84,
      workScore: 88,
      moneyScore: 76,
      healthScore: 80,
      familyScore: 82,
    ),
    ZodiacSignData(
      id: 'cancer',
      nameVi: 'Cự Giải',
      nameEn: 'Cancer',
      symbol: '♋',
      dateRange: '21/06 – 22/07',
      element: 'Nước',
      ruler: 'Mặt Trăng',
      quality: 'Thống lĩnh',
      luckyColor: 'Trắng ngọc trai',
      luckyNumber: '02',
      luckyHour: '20h – 22h',
      tagline: 'Ánh trăng dịu êm ôm ấp những trái tim nhạy cảm',
      dailyMessage:
          'Sự ấm áp từ gia đình và người thương mang lại cho bạn nguồn bình yên sâu lắng. Hãy tin vào linh cảm đầu tiên của mình.',
      mythology:
          'Gắn với hình ảnh chú cua trung thành được nữ thần Hera đưa lên bầu trời sao để vinh danh lòng tận tụy.',
      traits: ['Chu đáo', 'Sâu sắc', 'Trực giác', 'Ấm áp'],
      strengths: 'Biết chăm sóc, trung thành và có trực giác tuyệt vời.',
      cautions: 'Hay giữ nỗi buồn trong lòng thay vì chia sẻ.',
      loveScore: 93,
      workScore: 79,
      moneyScore: 81,
      healthScore: 86,
      familyScore: 95,
    ),
    ZodiacSignData(
      id: 'leo',
      nameVi: 'Sư Tử',
      nameEn: 'Leo',
      symbol: '♌',
      dateRange: '23/07 – 22/08',
      element: 'Lửa',
      ruler: 'Mặt Trời',
      quality: 'Kiên định',
      luckyColor: 'Vàng hoàng kim',
      luckyNumber: '01',
      luckyHour: '12h – 14h',
      tagline: 'Ánh mặt trời rực rỡ lan tỏa ấm áp và tự tin',
      dailyMessage:
          'Bạn dễ dàng thu hút sự chú ý tích cực hôm nay. Hãy chia sẻ ánh sáng của mình bằng sự lắng nghe chân thành.',
      mythology:
          'Sư tử Nemea biểu trưng cho khí phách vương giả, lòng hào hiệp và sức sống mãnh liệt.',
      traits: ['Tự tin', 'Hào phóng', 'Ấm áp', 'Lãnh đạo'],
      strengths: 'Trái tim rộng lượng, dám tỏa sáng và luôn khích lệ người khác.',
      cautions: 'Cần để ý lắng nghe góc nhìn trái chiều một cách mềm mỏng.',
      loveScore: 88,
      workScore: 90,
      moneyScore: 85,
      healthScore: 89,
      familyScore: 84,
    ),
    ZodiacSignData(
      id: 'virgo',
      nameVi: 'Xử Nữ',
      nameEn: 'Virgo',
      symbol: '♍',
      dateRange: '23/08 – 22/09',
      element: 'Đất',
      ruler: 'Sao Thủy',
      quality: 'Linh hoạt',
      luckyColor: 'Xanh ô liu',
      luckyNumber: '04',
      luckyHour: '08h – 10h',
      tagline: 'Sự tinh tế ẩn mình trong từng chi tiết nhỏ nhất',
      dailyMessage:
          'Một ngày tuyệt vời để sắp xếp công việc gọn gàng. Đừng quên cho bản thân nghỉ ngơi thay vì đòi hỏi sự hoàn hảo tuyệt đối.',
      mythology:
          'Gắn với nữ thần mùa màng và công lý Astraea, biểu tượng của sự thuần khiết và trí tuệ thực tế.',
      traits: ['Tỉ mỉ', 'Chân thành', 'Thông minh', 'Tận tâm'],
      strengths: 'Phân tích sắc bén, biết quan tâm bằng hành động thiết thực.',
      cautions: 'Đôi khi tự tạo áp lực cho bản thân vì suy nghĩ quá nhiều.',
      loveScore: 80,
      workScore: 93,
      moneyScore: 88,
      healthScore: 87,
      familyScore: 85,
    ),
    ZodiacSignData(
      id: 'libra',
      nameVi: 'Thiên Bình',
      nameEn: 'Libra',
      symbol: '♎',
      dateRange: '23/09 – 22/10',
      element: 'Khí',
      ruler: 'Sao Kim',
      quality: 'Thống lĩnh',
      luckyColor: 'Hồng phấn sương',
      luckyNumber: '06',
      luckyHour: '17h – 19h',
      tagline: 'Cán cân hài hòa giữa vẻ đẹp và lòng bao dung',
      dailyMessage:
          'Các mối quan hệ hôm nay trở nên êm dịu hơn bao giờ hết. Một lựa chọn cân bằng sẽ giúp bạn nhẹ lòng.',
      mythology:
          'Cán cân của nữ thần Themis tượng trưng cho sự công bằng, thanh lịch và hài hòa nội tâm.',
      traits: ['Thanh lịch', 'Công bằng', 'Hòa nhã', 'Thẩm mỹ'],
      strengths: 'Khéo léo dung hòa mâu thuẫn, yêu nghệ thuật và dễ mến.',
      cautions: 'Thỉnh thoảng do dự khi phải chọn giữa hai phương án tốt.',
      loveScore: 91,
      workScore: 82,
      moneyScore: 79,
      healthScore: 84,
      familyScore: 88,
    ),
    ZodiacSignData(
      id: 'scorpio',
      nameVi: 'Bọ Cạp',
      nameEn: 'Scorpio',
      symbol: '♏',
      dateRange: '23/10 – 21/11',
      element: 'Nước',
      ruler: 'Sao Diêm Vương',
      quality: 'Kiên định',
      luckyColor: 'Tím huyền',
      luckyNumber: '08',
      luckyHour: '21h – 23h',
      tagline: 'Chiều sâu bí ẩn và sức mạnh chuyển hóa mạnh mẽ',
      dailyMessage:
          'Sự tập trung cao độ giúp bạn nhìn thấu bản chất vấn đề. Hãy tin vào khả năng tự chữa lành và tái sinh của mình.',
      mythology:
          'Biểu tượng của sự chuyển hóa sâu sắc, lòng trung thành tuyệt đối và bản lĩnh trước thử thách.',
      traits: ['Sâu sắc', 'Bản lĩnh', 'Trung thành', 'Bí ẩn'],
      strengths: 'Ý chí bền bỉ, thấu hiểu tâm lý và bảo vệ người mình yêu hết lòng.',
      cautions: 'Cần mở lòng nhẹ nhàng hơn thay vì phòng bị quá mức.',
      loveScore: 89,
      workScore: 88,
      moneyScore: 86,
      healthScore: 82,
      familyScore: 83,
    ),
    ZodiacSignData(
      id: 'sagittarius',
      nameVi: 'Nhân Mã',
      nameEn: 'Sagittarius',
      symbol: '♐',
      dateRange: '22/11 – 21/12',
      element: 'Lửa',
      ruler: 'Sao Mộc',
      quality: 'Linh hoạt',
      luckyColor: 'Xanh lam đậm',
      luckyNumber: '03',
      luckyHour: '14h – 16h',
      tagline: 'Mũi tên tự do hướng về chân trời tri thức rộng mở',
      dailyMessage:
          'Tinh thần lạc quan giúp bạn nhìn thấy cơ hội giữa những điều quen thuộc. Rất hợp để học hỏi một điều mới.',
      mythology:
          'Nhân mã Chiron thông thái là người thầy của các vị anh hùng, tượng trưng cho tri thức và tự do.',
      traits: ['Lạc quan', 'Tự do', 'Thẳng thắn', 'Ham học hỏi'],
      strengths: 'Tầm nhìn rộng mở, vui vẻ và truyền năng lượng tích cực.',
      cautions: 'Đôi lúc nói quá thẳng khiến người nhạy cảm chạnh lòng.',
      loveScore: 83,
      workScore: 86,
      moneyScore: 80,
      healthScore: 90,
      familyScore: 81,
    ),
    ZodiacSignData(
      id: 'capricorn',
      nameVi: 'Ma Kết',
      nameEn: 'Capricorn',
      symbol: '♑',
      dateRange: '22/12 – 19/01',
      element: 'Đất',
      ruler: 'Sao Thổ',
      quality: 'Thống lĩnh',
      luckyColor: 'Xám khói & Vàng đồng',
      luckyNumber: '10',
      luckyHour: '07h – 09h',
      tagline: 'Bước chân vững chãi chinh phục những đỉnh cao tĩnh lặng',
      dailyMessage:
          'Sự kỷ luật âm thầm của bạn đang bắt đầu đơm hoa. Đừng quên tự thưởng cho mình một buổi tối thật thư giãn.',
      mythology:
          'Hình ảnh dê biển kiên cường leo lên đỉnh núi cao, đại diện cho trí tuệ chín chắn và trách nhiệm.',
      traits: ['Kỷ luật', 'Trách nhiệm', 'Điềm tĩnh', 'Tham vọng'],
      strengths: 'Bền bỉ, đáng tin cậy và có chiến lược dài hạn rõ ràng.',
      cautions: 'Hay gánh vác quá nhiều mà quên chia sẻ với người thân.',
      loveScore: 79,
      workScore: 95,
      moneyScore: 92,
      healthScore: 83,
      familyScore: 86,
    ),
    ZodiacSignData(
      id: 'aquarius',
      nameVi: 'Bảo Bình',
      nameEn: 'Aquarius',
      symbol: '♒',
      dateRange: '20/01 – 18/02',
      element: 'Khí',
      ruler: 'Sao Thiên Vương',
      quality: 'Kiên định',
      luckyColor: 'Xanh băng',
      luckyNumber: '11',
      luckyHour: '18h – 20h',
      tagline: 'Tư duy độc bản thắp sáng những điều chưa ai nghĩ tới',
      dailyMessage:
          'Một ý tưởng khác biệt hôm nay lại chính là chìa khóa gỡ rối. Hãy giữ không gian riêng để nuôi dưỡng cảm hứng.',
      mythology:
          'Người mang nước Ganymede rót dòng chảy tri thức và nhân ái xuống nhân gian.',
      traits: ['Độc lập', 'Sáng tạo', 'Nhân ái', 'Khác biệt'],
      strengths: 'Tầm nhìn đi trước thời đại, tôn trọng tự do và cởi mở.',
      cautions: 'Đôi khi giữ khoảng cách cảm xúc khiến đối phương khó đoán.',
      loveScore: 81,
      workScore: 89,
      moneyScore: 82,
      healthScore: 85,
      familyScore: 80,
    ),
  ];

  static ZodiacSignData zodiacById(String id) {
    return zodiacSigns.firstWhere(
      (z) => z.id == id,
      orElse: () => zodiacSigns.first,
    );
  }

  static const List<TarotSpreadData> tarotSpreads = [
    TarotSpreadData(
      id: 'yes_no',
      badge: '1 lá',
      title: 'Có / Không',
      subtitle: 'Trả lời nhanh câu hỏi cần quyết định dứt khoát.',
      cardCount: 1,
      slotLabels: ['Thông điệp'],
      icon: Icons.bolt_rounded,
      accent: LunaraColors.accentGold,
    ),
    TarotSpreadData(
      id: 'love_3',
      badge: '3 lá',
      title: 'Tình yêu',
      subtitle: 'Bản thân – Đối phương – Mối quan hệ tương lai.',
      cardCount: 3,
      slotLabels: ['1. Bản thân', '2. Đối phương', '3. Mối quan hệ'],
      icon: Icons.favorite_rounded,
      accent: LunaraColors.accentRose,
    ),
    TarotSpreadData(
      id: 'career_3',
      badge: '3 lá',
      title: 'Sự nghiệp & Tiền',
      subtitle: 'Định hướng công việc, cơ hội & thử thách tài chính.',
      cardCount: 3,
      slotLabels: ['1. Hiện tại', '2. Cơ hội', '3. Kết quả'],
      icon: Icons.auto_awesome_rounded,
      accent: LunaraColors.accentCyan,
    ),
    TarotSpreadData(
      id: 'classic_3',
      badge: '3 lá',
      title: 'Trải 3 lá kinh điển',
      subtitle: 'Quá khứ – Hiện tại – Tương lai theo dòng thời gian.',
      cardCount: 3,
      slotLabels: ['1. Quá khứ', '2. Hiện tại', '3. Tương lai'],
      icon: Icons.timelapse_rounded,
      accent: LunaraColors.accentViolet,
    ),
    TarotSpreadData(
      id: 'year_5',
      badge: '5 lá',
      title: 'Trải theo năm',
      subtitle: 'Toàn cảnh hành trình 4 mùa & bài học linh hồn.',
      cardCount: 5,
      slotLabels: ['1. Xuân', '2. Hạ', '3. Thu', '4. Đông', '5. Linh hồn'],
      icon: Icons.calendar_month_rounded,
      accent: LunaraColors.accentMint,
    ),
    TarotSpreadData(
      id: 'ai_free',
      badge: 'AI Tarot',
      title: 'Hỏi tự do',
      subtitle: 'Đặt câu hỏi riêng để AI Lunara chọn sơ đồ phù hợp.',
      cardCount: 3,
      slotLabels: ['1. Gốc rễ', '2. Gợi mở', '3. Lời khuyên'],
      icon: Icons.psychology_alt_rounded,
      accent: LunaraColors.accentGold,
    ),
  ];

  static final List<TarotCardData> all78TarotCards = _buildAll78Cards();

  static List<TarotCardData> _buildAll78Cards() {
    const majors = [
      ('0', 'The Fool', 'Kẻ Khờ', '✧', ['Khởi đầu', 'Tự do', 'Tin tưởng']),
      ('I', 'The Magician', 'Ảo Thuật Gia', '✦', ['Sáng tạo', 'Ý chí', 'Tài năng']),
      ('II', 'High Priestess', 'Nữ Tư Tế', '☽', ['Trực giác', 'Bí ẩn', 'Tĩnh lặng']),
      ('III', 'The Empress', 'Nữ Hoàng', '❀', ['Trù phú', 'Nuôi dưỡng', 'Vẻ đẹp']),
      ('IV', 'The Emperor', 'Hoàng Đế', '♛', ['Vững chãi', 'Kỷ luật', 'Bảo vệ']),
      ('V', 'The Hierophant', 'Giáo Hoàng', '⚜', ['Tri thức', 'Truyền thống', 'Dẫn lối']),
      ('VI', 'The Lovers', 'Đôi Tình Nhân', '♥', ['Gắn kết', 'Lựa chọn', 'Đồng điệu']),
      ('VII', 'The Chariot', 'Cỗ Xe', '⚡', ['Tiến bước', 'Bản lĩnh', 'Chiến thắng']),
      ('VIII', 'Strength', 'Sức Mạnh', '☀', ['Dịu dàng', 'Nội lực', 'Can đảm']),
      ('IX', 'The Hermit', 'Ẩn Sĩ', '✴', ['Chiêm nghiệm', 'Soi sáng', 'An yên']),
      ('X', 'Wheel of Fortune', 'Vòng Xoay Vận Mệnh', '☸', ['Chuyển mình', 'Chu kỳ', 'May mắn']),
      ('XI', 'Justice', 'Công Lý', '⚖', ['Cân bằng', 'Minh bạch', 'Sự thật']),
      ('XII', 'The Hanged Man', 'Người Treo Ngược', '☥', ['Góc nhìn mới', 'Chậm lại', 'Buông nhẹ']),
      ('XIII', 'Death', 'Chuyển Hóa', '☾', ['Khép lại', 'Tái sinh', 'Đổi mới']),
      ('XIV', 'Temperance', 'Điều Độ', '≈', ['Hài hòa', 'Chữa lành', 'Kiên nhẫn']),
      ('XV', 'The Devil', 'Bóng Tối', '◈', ['Ràng buộc', 'Nhận diện', 'Giải thoát']),
      ('XVI', 'The Tower', 'Tòa Tháp', '⚡', ['Thức tỉnh', 'Đột phá', 'Sáng tỏ']),
      ('XVII', 'The Star', 'Ngôi Sao Hy Vọng', '✦', ['Hy vọng', 'Chữa lành', 'Trực giác', 'Bình yên']),
      ('XVIII', 'The Moon', 'Mặt Trăng', '☽', ['Tiềm thức', 'Giấc mơ', 'Nhạy cảm']),
      ('XIX', 'The Sun', 'Mặt Trời', '☀', ['Rực rỡ', 'Niềm vui', 'Thành công']),
      ('XX', 'Judgement', 'Phán Xét', '✧', ['Gọi tên', 'Thức tỉnh', 'Bước ngoặt']),
      ('XXI', 'The World', 'Thế Giới', '◎', ['Trọn vẹn', 'Hoàn thành', 'Hành trình mới']),
    ];

    final list = <TarotCardData>[];
    for (var i = 0; i < majors.length; i++) {
      final (numeral, en, vi, sym, keys) = majors[i];
      list.add(
        TarotCardData(
          index: i,
          numeral: numeral,
          nameEn: en,
          nameVi: vi,
          suit: 'major',
          suitVi: 'Bộ Ẩn Chính (Major Arcana)',
          symbol: sym,
          keywords: keys,
          message:
              'Sau những khoảng lặng nhiều suy tư, lá $en mang đến tín hiệu của sự dịu lại và niềm tin mới. Bạn có thể tin vào nhịp điệu tự nhiên của mình mà không cần vội vàng. Ánh sáng từ tâm trí sẽ soi rọi con đường sắp tới.',
          advice:
              'Hãy dành 15 phút buổi tối viết ra một điều bạn biết ơn và cho phép bản thân nghỉ ngơi trọn vẹn.',
        ),
      );
    }

    const suits = [
      ('wands', 'Gậy', 'Wands', '🔥'),
      ('cups', 'Cốc', 'Cups', '💧'),
      ('swords', 'Kiếm', 'Swords', '⚔'),
      ('pentacles', 'Tiền', 'Pentacles', '★'),
    ];
    const ranks = [
      ('Ace', 'Át'),
      ('Two', 'Hai'),
      ('Three', 'Ba'),
      ('Four', 'Bốn'),
      ('Five', 'Năm'),
      ('Six', 'Sáu'),
      ('Seven', 'Bảy'),
      ('Eight', 'Tám'),
      ('Nine', 'Chín'),
      ('Ten', 'Mười'),
      ('Page', 'Tiểu Đồng'),
      ('Knight', 'Hiệp Sĩ'),
      ('Queen', 'Nữ Hoàng'),
      ('King', 'Nhà Vua'),
    ];

    var idx = 22;
    for (final (suitKey, suitVi, suitEn, sym) in suits) {
      for (var r = 0; r < ranks.length; r++) {
        final (rEn, rVi) = ranks[r];
        list.add(
          TarotCardData(
            index: idx++,
            numeral: '${r + 1}',
            nameEn: '$rEn of $suitEn',
            nameVi: '$rVi $suitVi',
            suit: suitKey,
            suitVi: 'Bộ $suitVi ($suitEn)',
            symbol: sym,
            keywords: ['Chuyển động', 'Gợi mở', 'Cân bằng'],
            message:
                'Lá $rVi $suitVi phản ánh dòng chảy năng lượng thực tế trong ngày của bạn. Hãy lắng nghe tín hiệu nhỏ xung quanh và giữ tâm thế cởi mở.',
            advice:
                'Tập trung vào một việc quan trọng nhất trong hôm nay và hoàn thành nó trong sự bình tĩnh.',
          ),
        );
      }
    }
    return list;
  }

  static TarotCardData get theStarCard => all78TarotCards[17];

  static const List<PalmLineReading> palmLines = [
    PalmLineReading(
      id: 'heart',
      shortLabel: 'Tâm đạo',
      title: 'Đường Tâm Đạo · Tình Cảm',
      subtitle: 'Trái tim ấm áp & Trực cảm sâu sắc',
      shapeBadge: 'Dài, cong nhẹ',
      feature: 'Rẽ nhánh hướng thượng cuối đường',
      description:
          'Đường Tâm đạo rõ nét và uốn cong mềm mại gợi mở một trái tim giàu cảm xúc, chân thành và tinh tế trong các mối quan hệ. Bạn thường đặt sự thấu hiểu, ấm áp và bình yên tinh thần lên hàng đầu khi gắn kết cùng người khác.',
      strength:
          'Giàu lòng trắc ẩn, trực giác tình cảm nhạy bén và có khả năng chữa lành tự nhiên cho đối phương.',
      advice:
          'Dành thêm không gian chăm sóc cảm xúc bản thân; thiết lập ranh giới nhẹ nhàng để tránh bị kiệt sức năng lượng.',
      color: LunaraColors.accentRose,
    ),
    PalmLineReading(
      id: 'head',
      shortLabel: 'Trí đạo',
      title: 'Đường Trí Đạo · Tư Duy',
      subtitle: 'Sáng tạo linh hoạt & Phân tích sâu',
      shapeBadge: 'Rõ nét, hơi nghiêng',
      feature: 'Hướng nhẹ về gò Thái Âm',
      description:
          'Đường Trí đạo sắc nét cho thấy sự hòa quyện đẹp giữa tư duy logic và trí tưởng tượng phong phú. Bạn tiếp nhận thông tin nhanh và thường nhìn thấy giải pháp mềm dẻo trong những tình huống phức tạp.',
      strength:
          'Khả năng học hỏi nhanh, giàu ý tưởng và trực giác thẩm mỹ tinh tế.',
      advice:
          'Ghi chép lại những ý tưởng lóe lên vào buổi tối để biến cảm hứng thành kế hoạch rõ ràng.',
      color: LunaraColors.accentCyan,
    ),
    PalmLineReading(
      id: 'life',
      shortLabel: 'Sinh đạo',
      title: 'Đường Sinh Đạo · Năng Lượng',
      subtitle: 'Sức sống bền bỉ & Khả năng hồi phục',
      shapeBadge: 'Vòng cung rộng',
      feature: 'Liên mạch, ôm trọn gò Kim Tinh',
      description:
          'Đường Sinh đạo uốn vòng rộng và đều đặn thể hiện nền tảng sinh lực ổn định, yêu thích sự ấm áp của gia đình và khả năng hồi phục tốt sau những giai đoạn bận rộn.',
      strength:
          'Kiên trì, giàu sức chịu đựng và luôn lan tỏa cảm giác an toàn.',
      advice:
          'Duy trì thói quen ngủ sớm và vận động nhẹ để giữ dòng năng lượng luôn lưu thông hài hòa.',
      color: LunaraColors.accentMint,
    ),
    PalmLineReading(
      id: 'fate',
      shortLabel: 'Vận mệnh',
      title: 'Đường Vận Mệnh · Định Hướng',
      subtitle: 'Tự chủ hành trình & Bước ngoặt rõ ràng',
      shapeBadge: 'Thẳng hướng lên',
      feature: 'Rõ dần từ trung tâm lòng bàn tay',
      description:
          'Đường Vận mệnh hiện rõ ở phần giữa lòng bàn tay cho thấy bạn ngày càng hiểu rõ giá trị cá nhân và chủ động kiến tạo con đường sự nghiệp theo đam mê thật sự.',
      strength:
          'Tự lập, kiên định với lựa chọn của mình và biết nắm bắt cơ hội đúng thời điểm.',
      advice:
          'Tin tưởng vào bước chuyển mình sắp tới — sự chuẩn bị âm thầm của bạn sẽ sớm được ghi nhận.',
      color: LunaraColors.accentGold,
    ),
  ];

  static const List<ConstellationData> constellations = [
    ConstellationData(
      nameVi: 'Chòm sao Lạp Hộ',
      nameEn: 'Orion',
      subtitle: 'Orion · Thợ săn vĩ đại trên bầu trời đêm',
      brightestStar: 'Rigel (0.13m)',
      bestSeason: 'Tháng 11 – 3',
      description:
          'Một trong những chòm sao rực rỡ và dễ nhận ra nhất vào mùa đông tại Việt Nam, nổi bật với ba ngôi sao thẳng hàng tạo thành chiếc đai lưng huyền thoại của chàng thợ săn Lạp Hộ.',
    ),
    ConstellationData(
      nameVi: 'Chòm sao Đại Hùng',
      nameEn: 'Ursa Major',
      subtitle: 'Ursa Major · Bắc Đẩu Thất Tinh dẫn lối',
      brightestStar: 'Alioth (1.76m)',
      bestSeason: 'Tháng 3 – 6',
      description:
          'Nổi tiếng với nhóm 7 ngôi sao Bắc Đẩu hình chiếc gáo, giúp định hướng tìm sao Bắc Cực trên bầu trời phương Bắc.',
    ),
    ConstellationData(
      nameVi: 'Chòm sao Thiên Hậu',
      nameEn: 'Cassiopeia',
      subtitle: 'Cassiopeia · Vương miện chữ W rực sáng',
      brightestStar: 'Schedar (2.24m)',
      bestSeason: 'Tháng 10 – 1',
      description:
          'Dễ nhận diện nhờ 5 ngôi sao sáng xếp thành hình chữ W hoặc M nằm gần dải Ngân Hà.',
    ),
    ConstellationData(
      nameVi: 'Chòm sao Thiên Yết',
      nameEn: 'Scorpius',
      subtitle: 'Scorpius · Trái tim đỏ Antares',
      brightestStar: 'Antares (1.06m)',
      bestSeason: 'Tháng 6 – 8',
      description:
          'Chòm sao mùa hè rực rỡ với ngôi sao siêu khổng lồ đỏ Antares tỏa sáng như trái tim của bọ cạp.',
    ),
  ];
}
