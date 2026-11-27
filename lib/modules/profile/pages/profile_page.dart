import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/glass_quality_cubit.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';
import '../../lunara_data/lunara_user_cubit.dart';

/// 10 · Tôi · Lunara
@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<LunaraUserCubit>().state;
    final zodiac = LunaraMockData.zodiacById(user.zodiacId);
    final glassQuality = context.watch<GlassQualityCubit>().state;

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TÀI KHOẢN & THIẾT LẬP',
                          style: LunaraTypography.caption(
                            letterSpacing: 1.8,
                            color: LunaraColors.accentGold,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Tôi',
                          style: LunaraTypography.displayMedium(fontSize: 30),
                        ),
                      ],
                    ),
                    LiquidGlassChip(
                      label: 'Sửa hồ sơ',
                      selected: true,
                      onTap: () => context.router.push(const ProfileBirthRoute()),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // User Profile & Astro Triad Card
                LiquidGlassCard(
                  borderRadius: 26,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  LunaraColors.accentViolet,
                                  LunaraColors.bgAurora,
                                ],
                              ),
                              border: Border.all(
                                color: LunaraColors.accentGold.withValues(alpha: 0.6),
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                zodiac.symbol,
                                style: const TextStyle(fontSize: 28),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      user.name,
                                      style: LunaraTypography.displaySmall(
                                        fontSize: 24,
                                      ),
                                    ),
                                    const LunaraBadge(
                                      text: 'Hành trình 82 ngày',
                                      color: LunaraColors.accentViolet,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${user.formattedBirthDate} · ${user.birthPlace}',
                                  style: LunaraTypography.caption(fontSize: 12.5),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _triadTile('☀️ Mặt Trời', zodiac.nameVi),
                          const SizedBox(width: 8),
                          _triadTile('🌙 Mặt Trăng', 'Thiên Bình'),
                          const SizedBox(width: 8),
                          _triadTile('⬆️ Cung Mọc', 'Bọ Cạp'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Premium Upgrade Banner
                LiquidGlassCard(
                  goldAccent: true,
                  borderRadius: 24,
                  padding: const EdgeInsets.all(18),
                  onTap: () => context.router.push(const PremiumRoute()),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: LunaraColors.accentGold.withValues(alpha: 0.2),
                        ),
                        child: const Icon(
                          Icons.workspace_premium_rounded,
                          color: LunaraColors.accentGold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  user.isPremium
                                      ? 'Lunara Premium Đang Hoạt Động'
                                      : 'Nâng cấp Lunara Premium',
                                  style: LunaraTypography.label(
                                    fontWeight: FontWeight.w600,
                                    color: LunaraColors.accentGold,
                                  ),
                                ),
                                if (!user.isPremium)
                                  const LunaraBadge(text: 'Ưu đãi'),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Không quảng cáo · Quét chỉ tay & Chat AI không giới hạn · Xuất PDF lá số',
                              style: LunaraTypography.caption(fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: LunaraColors.accentGold,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // History Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Lịch sử của bạn',
                      style: LunaraTypography.displaySmall(fontSize: 21),
                    ),
                    Text(
                      'Xem tất cả',
                      style: LunaraTypography.caption(
                        color: LunaraColors.accentGold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LiquidGlassCard(
                  borderRadius: 24,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
                  child: Column(
                    children: [
                      _historyTile(
                        emoji: '🎴',
                        title: 'Bài Tarot đã rút',
                        subtitle: 'Gần nhất: Hôm nay, 08:30',
                        badge: '12 lượt',
                        onTap: () => context.router.push(
                          TarotResultRoute(cardIndex: 17, spreadTitle: 'Lá bài hôm nay'),
                        ),
                      ),
                      const Divider(height: 1),
                      _historyTile(
                        emoji: '✋',
                        title: 'Chỉ tay đã quét',
                        subtitle: 'Bàn tay trái · Tâm đạo sâu',
                        badge: '3 lần',
                        onTap: () => context.router.push(
                          PalmResultRoute(handSide: 'Tay trái'),
                        ),
                      ),
                      const Divider(height: 1),
                      _historyTile(
                        emoji: '✨',
                        title: 'Trò chuyện cùng AI',
                        subtitle: 'Chủ đề: Tình duyên & Định mệnh',
                        badge: '8 cuộc',
                        onTap: () => context.router.push(ChatAiRoute()),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Settings Section
                Text(
                  'Cài đặt',
                  style: LunaraTypography.displaySmall(fontSize: 21),
                ),
                const SizedBox(height: 10),
                LiquidGlassCard(
                  borderRadius: 24,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _settingRow(
                        icon: Icons.language_rounded,
                        title: 'Ngôn ngữ',
                        trailing: Text(
                          'Tiếng Việt',
                          style: LunaraTypography.label(
                            color: LunaraColors.accentGold,
                          ),
                        ),
                      ),
                      const Divider(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.notifications_none_rounded,
                            color: LunaraColors.accentViolet,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Thông báo hằng ngày · 08:00',
                                  style: LunaraTypography.label(fontSize: 14),
                                ),
                                Text(
                                  'Thông điệp vũ trụ mỗi ban mai',
                                  style: LunaraTypography.caption(fontSize: 11.5),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: user.dailyReminder,
                            activeThumbColor: LunaraColors.accentGold,
                            onChanged: (v) => context
                                .read<LunaraUserCubit>()
                                .setDailyReminder(v),
                          ),
                        ],
                      ),
                      const Divider(height: 22),
                      // Glass Quality 3-tier switcher: Full | Lite | Giảm
                      Text(
                        'Chế độ hiệu ứng kính',
                        style: LunaraTypography.label(fontSize: 14),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tối ưu hiệu năng & độ mờ Liquid',
                        style: LunaraTypography.caption(fontSize: 11.5),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _qualityButton(
                            context,
                            'Full',
                            GlassQuality.full,
                            glassQuality,
                          ),
                          const SizedBox(width: 8),
                          _qualityButton(
                            context,
                            'Lite',
                            GlassQuality.lite,
                            glassQuality,
                          ),
                          const SizedBox(width: 8),
                          _qualityButton(
                            context,
                            'Giảm',
                            GlassQuality.fallback,
                            glassQuality,
                          ),
                        ],
                      ),
                      const Divider(height: 22),
                      _settingRow(
                        icon: Icons.shield_outlined,
                        title: 'Quản lý & xóa dữ liệu',
                        onTap: () =>
                            context.router.push(const PalmPrivacyRoute()),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: LunaraColors.textTertiary,
                        ),
                      ),
                      const Divider(height: 22),
                      _settingRow(
                        icon: Icons.help_outline_rounded,
                        title: 'Chính sách riêng tư & Liên hệ',
                        onTap: () =>
                            context.router.push(const PalmPrivacyRoute()),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: LunaraColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Lunara v2.4.0 · Soi sáng nội tâm của bạn',
                    style: LunaraTypography.caption(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _triadTile(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        ),
        child: Column(
          children: [
            Text(label, style: LunaraTypography.caption(fontSize: 10.5)),
            const SizedBox(height: 4),
            Text(
              value,
              style: LunaraTypography.label(
                fontSize: 13,
                color: LunaraColors.accentGold,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _historyTile({
    required String emoji,
    required String title,
    required String subtitle,
    required String badge,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      onTap: onTap,
      leading: Text(emoji, style: const TextStyle(fontSize: 22)),
      title: Text(title, style: LunaraTypography.label(fontSize: 14)),
      subtitle: Text(subtitle, style: LunaraTypography.caption(fontSize: 11.5)),
      trailing: LunaraBadge(text: badge, color: LunaraColors.accentViolet),
    );
  }

  Widget _settingRow({
    required IconData icon,
    required String title,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: LunaraColors.accentViolet, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: LunaraTypography.label(fontSize: 14)),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _qualityButton(
    BuildContext context,
    String label,
    GlassQuality target,
    GlassQuality current,
  ) {
    final active = target == current;
    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<GlassQualityCubit>().setQuality(target),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: active
                ? LunaraColors.accentGold.withValues(alpha: 0.22)
                : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: active
                  ? LunaraColors.accentGold
                  : Colors.white.withValues(alpha: 0.14),
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: LunaraTypography.label(
                fontSize: 13,
                color: active ? LunaraColors.accentGold : LunaraColors.textSecondary,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
