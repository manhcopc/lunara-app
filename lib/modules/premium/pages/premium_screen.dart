import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_user_cubit.dart';

/// 11 · Premium · Lunara
@RoutePage()
class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _selectedPlan = 1; // 0: Tuần, 1: Năm (recommended), 2: Tháng

  static const _benefits = [
    'Không quảng cáo, trải nghiệm tĩnh lặng trọn vẹn',
    'Quét chỉ tay AI không giới hạn & xem đường phụ',
    'Chat AI không giới hạn với ngữ cảnh cá nhân hóa',
    'Lá số sinh đầy đủ & xuất báo cáo PDF chi tiết',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.palmistryWarm,
        child: SafeArea(
          child: Column(
            children: [
              const LunaraAppBar(
                title: 'Lunara Premium',
                subtitle: 'Trải nghiệm trọn vẹn',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
                  child: Column(
                    children: [
                      // Crown halo
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              LunaraColors.accentGold.withValues(alpha: 0.35),
                              LunaraColors.accentViolet.withValues(alpha: 0.14),
                              Colors.transparent,
                            ],
                          ),
                          border: Border.all(
                            color: LunaraColors.accentGold.withValues(alpha: 0.6),
                          ),
                        ),
                        child: const Icon(
                          Icons.workspace_premium_rounded,
                          size: 38,
                          color: LunaraColors.accentGold,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Mở trọn vẹn bầu trời của bạn',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.displayMedium(fontSize: 30),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Trải nghiệm Lunara sâu sắc, riêng tư và không gián đoạn mỗi ngày.',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.body(fontSize: 14),
                      ),
                      const SizedBox(height: 18),

                      // Benefits card
                      LiquidGlassCard(
                        borderRadius: 24,
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: _benefits
                              .map(
                                (b) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.auto_awesome_rounded,
                                        color: LunaraColors.accentGold,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          b,
                                          style: LunaraTypography.label(fontSize: 13.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Plans
                      _planCard(
                        index: 0,
                        title: 'Gói Tuần',
                        subtitle: 'Thanh toán mỗi tuần',
                        price: '39.000đ',
                        period: '/tuần',
                      ),
                      const SizedBox(height: 10),
                      _planCard(
                        index: 1,
                        title: 'Gói Năm',
                        subtitle: 'Tương đương ~41.500đ / tháng',
                        price: '499.000đ',
                        period: '/năm',
                        originalPrice: '1.188.000đ',
                        badge: 'Tiết kiệm 58% · Phổ biến',
                      ),
                      const SizedBox(height: 10),
                      _planCard(
                        index: 2,
                        title: 'Gói Tháng',
                        subtitle: 'Linh hoạt theo tháng',
                        price: '99.000đ',
                        period: '/tháng',
                      ),
                      const SizedBox(height: 22),

                      LiquidGlassPillButton(
                        label: 'Dùng thử 3 ngày miễn phí',
                        trailingIcon: Icons.arrow_forward_rounded,
                        onPressed: () {
                          context.read<LunaraUserCubit>().activatePremium();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Đã kích hoạt Lunara Premium (demo) ✦'),
                            ),
                          );
                          context.router.maybePop();
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Sau 3 ngày sẽ gia hạn 499.000đ/năm. Hủy bất cứ lúc nào trong cài đặt Google Play.',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.caption(fontSize: 11.5),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Khôi phục giao dịch  •  Điều khoản  •  Chính sách riêng tư',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.caption(
                          fontSize: 11.5,
                          color: LunaraColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _planCard({
    required int index,
    required String title,
    required String subtitle,
    required String price,
    required String period,
    String? originalPrice,
    String? badge,
  }) {
    final selected = _selectedPlan == index;
    return LiquidGlassCard(
      onTap: () => setState(() => _selectedPlan = index),
      borderRadius: 22,
      padding: const EdgeInsets.all(16),
      goldAccent: selected,
      borderColor: selected
          ? LunaraColors.accentGold
          : Colors.white.withValues(alpha: 0.14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (badge != null) ...[
            LunaraBadge(text: badge),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected
                    ? LunaraColors.accentGold
                    : LunaraColors.textTertiary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: LunaraTypography.title(fontSize: 16),
                    ),
                    Text(
                      subtitle,
                      style: LunaraTypography.caption(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        price,
                        style: LunaraTypography.title(
                          fontSize: 17,
                          color: selected
                              ? LunaraColors.accentGold
                              : LunaraColors.textPrimary,
                        ),
                      ),
                      Text(
                        period,
                        style: LunaraTypography.caption(fontSize: 11),
                      ),
                    ],
                  ),
                  if (originalPrice != null)
                    Text(
                      originalPrice,
                      style: LunaraTypography.caption(fontSize: 11).copyWith(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
