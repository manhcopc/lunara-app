import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_painters.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';
import '../../lunara_data/lunara_user_cubit.dart';

/// 24 · Cung hoàng đạo | 27 · Chòm sao | 28 · Lá số sinh
@RoutePage()
class AstrologyHubPage extends StatefulWidget {
  const AstrologyHubPage({super.key});

  @override
  State<AstrologyHubPage> createState() => _AstrologyHubPageState();
}

class _AstrologyHubPageState extends State<AstrologyHubPage> {
  int _section = 0; // 0: Cung hoàng đạo (24), 1: Chòm sao (27), 2: Lá số sinh (28)
  String _selectedZodiacId = 'pisces';
  int _periodIndex = 0; // 0: Hôm nay, 1: Tuần, 2: Tháng
  int _constellationIndex = 0;
  bool _arEnabled = false;

  @override
  Widget build(BuildContext context) {
    final user = context.watch<LunaraUserCubit>().state;
    final zodiac = LunaraMockData.zodiacById(_selectedZodiacId);
    final mood = switch (_section) {
      1 => CosmicMood.constellationNight,
      2 => CosmicMood.defaultCosmic,
      _ => CosmicMood.zodiacElement,
    };

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: mood,
        customOrbColor:
            _section == 0 ? LunaraColors.elementColor(zodiac.element) : null,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Header + 3-Segment Switcher
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'LUNARA ASTROLOGY',
                              style: LunaraTypography.caption(
                                letterSpacing: 1.8,
                                color: LunaraColors.accentGold,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Cung & Sao',
                              style: LunaraTypography.displayMedium(fontSize: 30),
                            ),
                          ],
                        ),
                        if (_section == 2)
                          const LunaraBadge(
                            text: 'Thời khắc thực',
                            color: LunaraColors.accentCyan,
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LiquidGlassCard(
                      borderRadius: 999,
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        children: [
                          _segTab('Cung hoàng đạo', 0),
                          _segTab('Chòm sao', 1),
                          _segTab('Lá số sinh', 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 112),
                  child: switch (_section) {
                    1 => _buildConstellations27(context),
                    2 => _buildBirthChart28(context, user),
                    _ => _buildZodiac24(context, zodiac),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _segTab(String label, int index) {
    final active = _section == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _section = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active
                ? LunaraColors.accentGold.withValues(alpha: 0.22)
                : Colors.transparent,
            border: active
                ? Border.all(
                    color: LunaraColors.accentGold.withValues(alpha: 0.55),
                  )
                : null,
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LunaraTypography.caption(
                fontSize: 12,
                color: active ? LunaraColors.accentGold : LunaraColors.textSecondary,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Screen 24 · Cung hoàng đạo
  Widget _buildZodiac24(BuildContext context, ZodiacSignData zodiac) {
    final elemColor = LunaraColors.elementColor(zodiac.element);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'CHỌN CUNG KHÁM PHÁ',
              style: LunaraTypography.caption(letterSpacing: 1.2),
            ),
            Text(
              'Cung của bạn: Song Ngư',
              style: LunaraTypography.caption(color: LunaraColors.accentGold),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // 12-Sign horizontal selector
        SizedBox(
          height: 72,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: LunaraMockData.zodiacSigns.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final z = LunaraMockData.zodiacSigns[i];
              final selected = z.id == _selectedZodiacId;
              return GestureDetector(
                onTap: () => setState(() => _selectedZodiacId = z.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 72,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: selected
                        ? elemColor.withValues(alpha: 0.22)
                        : Colors.white.withValues(alpha: 0.06),
                    border: Border.all(
                      color: selected
                          ? elemColor
                          : Colors.white.withValues(alpha: 0.14),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(z.symbol, style: const TextStyle(fontSize: 22)),
                      const SizedBox(height: 4),
                      Text(
                        z.nameVi,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: LunaraTypography.caption(
                          fontSize: 10.5,
                          color: selected
                              ? LunaraColors.textPrimary
                              : LunaraColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Hôm nay | Tuần | Tháng chips
        Row(
          children: [
            for (final (i, label) in [(0, 'Hôm nay'), (1, 'Tuần'), (2, 'Tháng')]) ...[
              LiquidGlassChip(
                label: label,
                selected: _periodIndex == i,
                onTap: () => setState(() => _periodIndex = i),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 14),

        // Main Zodiac Daily Card
        LiquidGlassCard(
          borderRadius: 26,
          padding: const EdgeInsets.all(20),
          tintColor: elemColor,
          borderColor: elemColor.withValues(alpha: 0.45),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          zodiac.nameVi,
                          style: LunaraTypography.displayMedium(fontSize: 28),
                        ),
                        Text(
                          '${zodiac.dateRange} · Nguyên tố ${zodiac.element} · ${zodiac.ruler}',
                          style: LunaraTypography.caption(color: elemColor),
                        ),
                      ],
                    ),
                  ),
                  Text(zodiac.symbol, style: const TextStyle(fontSize: 38)),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                '“${zodiac.dailyMessage}”',
                style: LunaraTypography.body(
                  fontSize: 14.5,
                  color: LunaraColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _statBox('Số may mắn', zodiac.luckyNumber),
                  const SizedBox(width: 8),
                  _statBox('Màu sắc', zodiac.luckyColor.split('&').first.trim()),
                  const SizedBox(width: 8),
                  _statBox('Giờ đẹp', zodiac.luckyHour),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 5 Aspect Energy Scores
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Chỉ số năng lượng ngày',
              style: LunaraTypography.displaySmall(fontSize: 20),
            ),
            Text('5 phương diện', style: LunaraTypography.caption()),
          ],
        ),
        const SizedBox(height: 10),
        LiquidGlassCard(
          borderRadius: 24,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _aspectBar(
                'Tình yêu',
                zodiac.loveScore,
                'Cởi mở lắng nghe sẽ giúp kết nối trở nên ấm áp và sâu sắc hơn.',
                LunaraColors.accentRose,
              ),
              const Divider(height: 20),
              _aspectBar(
                'Công việc',
                zodiac.workScore,
                'Phù hợp để hoàn thiện các ý tưởng sáng tạo thay vì vội vàng quyết định.',
                LunaraColors.accentCyan,
              ),
              const Divider(height: 20),
              _aspectBar(
                'Tiền bạc',
                zodiac.moneyScore,
                'Chi tiêu cân bằng, tránh mua sắm theo cảm xúc buổi tối.',
                LunaraColors.accentGold,
              ),
              const Divider(height: 20),
              _aspectBar(
                'Sức khỏe',
                zodiac.healthScore,
                'Ngủ sớm và uống đủ nước giúp tinh thần nhẹ nhàng hơn.',
                LunaraColors.accentMint,
              ),
              const Divider(height: 20),
              _aspectBar(
                'Gia đình',
                zodiac.familyScore,
                'Một lời hỏi thăm nhỏ mang lại cảm giác bình yên cho cả nhà.',
                LunaraColors.accentViolet,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Quick Links to Screen 25 (Hợp cung) & Screen 26 (Tìm hiểu cung)
        Row(
          children: [
            Expanded(
              child: LiquidGlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                goldAccent: true,
                onTap: () =>
                    context.router.push(const ZodiacCompatibilityRoute()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.join_inner_rounded,
                      color: LunaraColors.accentGold,
                    ),
                    const SizedBox(height: 10),
                    Text('Hợp cung', style: LunaraTypography.title(fontSize: 15)),
                    Text(
                      'Đo độ tương hợp 2 cung',
                      style: LunaraTypography.caption(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: LiquidGlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                onTap: () => context.router.push(
                  ZodiacDetailRoute(zodiacId: zodiac.id),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.menu_book_rounded,
                      color: LunaraColors.accentViolet,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tìm hiểu cung',
                      style: LunaraTypography.title(fontSize: 15),
                    ),
                    Text(
                      'Thần thoại & tính cách',
                      style: LunaraTypography.caption(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const LunaraDisclaimer(),
      ],
    );
  }

  /// Screen 27 · Chòm sao
  Widget _buildConstellations27(BuildContext context) {
    final c = LunaraMockData.constellations[_constellationIndex];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const LunaraBadge(
              text: '🌙 Trăng khuyết · 68% · Hà Nội 21:00',
              color: LunaraColors.accentCyan,
            ),
            LiquidGlassChip(
              label: _arEnabled ? 'AR Đang bật' : 'Hướng lên trời AR',
              selected: _arEnabled,
              accentColor: LunaraColors.accentGold,
              onTap: () => setState(() => _arEnabled = !_arEnabled),
            ),
          ],
        ),
        const SizedBox(height: 14),

        const ConstellationMapWidget(height: 246),
        const SizedBox(height: 14),

        // Quick constellation switcher
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: LunaraMockData.constellations.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final item = LunaraMockData.constellations[i];
              return LiquidGlassChip(
                label: item.nameVi.replaceFirst('Chòm sao ', ''),
                selected: _constellationIndex == i,
                accentColor: LunaraColors.accentCyan,
                onTap: () => setState(() => _constellationIndex = i),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        LiquidGlassCard(
          borderRadius: 26,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(c.nameVi, style: LunaraTypography.displaySmall(fontSize: 24)),
                  const LunaraBadge(
                    text: 'Đang chọn',
                    color: LunaraColors.accentCyan,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                c.subtitle,
                style: LunaraTypography.serifItalic(
                  fontSize: 14.5,
                  color: LunaraColors.accentGold,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _statBox('Sao sáng nhất', c.brightestStar),
                  const SizedBox(width: 10),
                  _statBox('Dễ quan sát', c.bestSeason),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                c.description,
                style: LunaraTypography.body(
                  fontSize: 14,
                  color: LunaraColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: LiquidGlassPillButton(
                      label: 'Danh sách 88 chòm sao',
                      primary: false,
                      height: 44,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Danh mục 88 chòm sao quốc tế (IAU) ✦'),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  LiquidGlassPillButton(
                    label: 'Hỏi AI',
                    height: 44,
                    fullWidth: false,
                    onPressed: () => context.router.push(
                      ChatAiRoute(
                        initialTopic: 'Kể cho mình nghe thần thoại về ${c.nameVi} nhé?',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Screen 28 · Lá số sinh
  Widget _buildBirthChart28(BuildContext context, LunaraUserState user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LiquidGlassCard(
          borderRadius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              const Icon(
                Icons.person_pin_circle_outlined,
                color: LunaraColors.accentGold,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${user.name} · ${user.formattedBirthDate} · ${user.birthTime} · ${user.birthPlace}',
                  style: LunaraTypography.caption(
                    color: LunaraColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        LiquidGlassCard(
          borderRadius: 26,
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '✦ Bản đồ sao cá nhân',
                    style: LunaraTypography.title(fontSize: 16),
                  ),
                  const LunaraBadge(
                    text: 'Hệ Placidus',
                    color: LunaraColors.accentViolet,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Center(child: BirthChartWheelWidget(size: 242)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _legendDot(LunaraColors.accentCyan, 'Tam hợp (Trine)'),
                  const SizedBox(width: 12),
                  _legendDot(LunaraColors.accentGold, 'Lục hợp (Sextile)'),
                  const SizedBox(width: 12),
                  _legendDot(LunaraColors.accentRose, 'Vuông góc'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Big 3: Sun / Moon / Rising
        Row(
          children: [
            _bigThreeCard('Mặt Trời', 'Song Ngư ♓', 'Bản ngã'),
            const SizedBox(width: 8),
            _bigThreeCard('Mặt Trăng', 'Thiên Bình ♎', 'Cảm xúc'),
            const SizedBox(width: 8),
            _bigThreeCard('Cung Mọc', 'Bọ Cạp ♏', 'Ấn tượng đầu'),
          ],
        ),
        const SizedBox(height: 18),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '✧ Diễn giải hành tinh',
              style: LunaraTypography.displaySmall(fontSize: 20),
            ),
            Text('Nhà 1 — 12', style: LunaraTypography.caption()),
          ],
        ),
        const SizedBox(height: 10),

        _planetCard(
          '☿',
          'Sao Thủy · Bạch Dương',
          'Nhà 5',
          'Tư duy nhanh nhạy, diễn đạt chân thành và giàu năng lượng sáng tạo tự nhiên.',
          LunaraColors.accentCyan,
        ),
        const SizedBox(height: 10),
        _planetCard(
          '♀',
          'Sao Kim · Song Ngư',
          'Nhà 4',
          'Yêu sâu sắc, luôn tìm kiếm sự dịu dàng và an toàn thầm kín trong không gian tình cảm.',
          LunaraColors.accentRose,
        ),
        const SizedBox(height: 10),
        _planetCard(
          '♂',
          'Sao Hỏa · Bọ Cạp',
          'Nhà 1',
          'Ý chí bền bỉ, tập trung cao độ khi dốc lòng theo đuổi mục tiêu bạn thực sự tin tưởng.',
          LunaraColors.accentGold,
        ),
        const SizedBox(height: 16),

        LiquidGlassPillButton(
          label: 'Xuất PDF lá số đầy đủ (VIP)',
          leadingIcon: Icons.picture_as_pdf_rounded,
          onPressed: () => context.router.push(const PremiumRoute()),
        ),
        const LunaraDisclaimer(),
      ],
    );
  }

  Widget _statBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withValues(alpha: 0.06),
          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: LunaraTypography.caption(fontSize: 10.5)),
            const SizedBox(height: 2),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LunaraTypography.label(
                fontSize: 12.5,
                color: LunaraColors.accentGold,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aspectBar(String title, int pct, String desc, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: LunaraTypography.label(fontWeight: FontWeight.w600)),
            Text(
              '$pct%',
              style: LunaraTypography.label(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: pct / 100.0,
            minHeight: 6,
            backgroundColor: Colors.white.withValues(alpha: 0.10),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        const SizedBox(height: 6),
        Text(desc, style: LunaraTypography.caption(fontSize: 12)),
      ],
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 4),
        Text(label, style: LunaraTypography.caption(fontSize: 10.5)),
      ],
    );
  }

  Widget _bigThreeCard(String label, String sign, String role) {
    return Expanded(
      child: LiquidGlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Column(
          children: [
            Text(label, style: LunaraTypography.caption(fontSize: 11)),
            const SizedBox(height: 4),
            Text(
              sign,
              textAlign: TextAlign.center,
              style: LunaraTypography.label(
                fontSize: 12.5,
                color: LunaraColors.accentGold,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(role, style: LunaraTypography.caption(fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _planetCard(
    String glyph,
    String title,
    String house,
    String desc,
    Color accent,
  ) {
    return LiquidGlassCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.16),
              border: Border.all(color: accent.withValues(alpha: 0.4)),
            ),
            child: Center(
              child: Text(glyph, style: TextStyle(fontSize: 20, color: accent)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: LunaraTypography.label(fontWeight: FontWeight.w600),
                    ),
                    LunaraBadge(text: house, color: accent),
                  ],
                ),
                const SizedBox(height: 6),
                Text(desc, style: LunaraTypography.caption(fontSize: 12.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
