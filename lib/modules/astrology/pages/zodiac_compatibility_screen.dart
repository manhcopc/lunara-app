import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';

/// 25 · Cung & Sao · Hợp cung · Lunara
@RoutePage()
class ZodiacCompatibilityScreen extends StatefulWidget {
  const ZodiacCompatibilityScreen({super.key});

  @override
  State<ZodiacCompatibilityScreen> createState() =>
      _ZodiacCompatibilityScreenState();
}

class _ZodiacCompatibilityScreenState extends State<ZodiacCompatibilityScreen> {
  int _signAIndex = 0; // Song Ngư
  int _signBIndex = 4; // Cự Giải

  @override
  Widget build(BuildContext context) {
    final signA = LunaraMockData.zodiacSigns[_signAIndex];
    final signB = LunaraMockData.zodiacSigns[_signBIndex];
    final sameElement = signA.element == signB.element;
    final score = sameElement ? 88 : 79 + ((_signAIndex + _signBIndex) % 14);

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.zodiacElement,
        child: SafeArea(
          child: Column(
            children: [
              const LunaraAppBar(
                title: 'Hợp cung',
                subtitle: 'Lunara Astrology',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
                  child: Column(
                    children: [
                      // Two-Sign Picker Row
                      Row(
                        children: [
                          Expanded(
                            child: _signPickerCard(
                              label: 'Bạn',
                              sign: signA,
                              onTap: () => setState(
                                () => _signAIndex =
                                    (_signAIndex + 1) % LunaraMockData.zodiacSigns.length,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: LunaraColors.accentGold.withValues(alpha: 0.16),
                                border: Border.all(
                                  color: LunaraColors.accentGold.withValues(alpha: 0.5),
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  '★',
                                  style: TextStyle(color: LunaraColors.accentGold),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: _signPickerCard(
                              label: 'Đối phương',
                              sign: signB,
                              onTap: () => setState(
                                () => _signBIndex =
                                    (_signBIndex + 1) % LunaraMockData.zodiacSigns.length,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Big Compatibility Score Halo Card
                      LiquidGlassCard(
                        goldAccent: true,
                        borderRadius: 28,
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          children: [
                            Container(
                              width: 118,
                              height: 118,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    LunaraColors.accentGold.withValues(alpha: 0.25),
                                    LunaraColors.accentViolet.withValues(alpha: 0.12),
                                    Colors.transparent,
                                  ],
                                ),
                                border: Border.all(
                                  color: LunaraColors.accentGold,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '$score%',
                                  style: LunaraTypography.displayLarge(
                                    fontSize: 38,
                                    color: LunaraColors.accentGold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Hòa hợp sâu sắc',
                              style: LunaraTypography.displaySmall(fontSize: 24),
                            ),
                            const SizedBox(height: 6),
                            const LunaraBadge(text: '✦ Cực kỳ hiếm gặp ✦'),
                            const SizedBox(height: 8),
                            Text(
                              '${signA.element} × ${signB.element} · Đồng điệu cảm xúc tự nhiên',
                              style: LunaraTypography.caption(
                                color: LunaraColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      _compatAspectCard(
                        'Tình yêu',
                        '92%',
                        'Tuyệt hảo',
                        'Hai bạn dễ dàng cảm nhận cảm xúc của nhau mà không cần nhiều lời. Sự dịu dàng và thấu hiểu là sợi dây gắn kết bền chặt.',
                        LunaraColors.accentRose,
                      ),
                      const SizedBox(height: 10),
                      _compatAspectCard(
                        'Bạn bè',
                        '86%',
                        'Thân thiết',
                        'Cùng chia sẻ thế giới nội tâm phong phú, luôn sẵn lòng lắng nghe nhau vào những lúc cần bình yên.',
                        LunaraColors.accentCyan,
                      ),
                      const SizedBox(height: 10),
                      _compatAspectCard(
                        'Công việc',
                        '80%',
                        'Ăn ý',
                        'Sáng tạo ăn ý khi phối hợp, nhưng nên đặt mục tiêu thực tế rõ ràng để giữ đúng tiến độ.',
                        LunaraColors.accentGold,
                      ),
                      const SizedBox(height: 18),

                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: LiquidGlassPillButton(
                              label: 'Hỏi AI sâu hơn',
                              leadingIcon: Icons.auto_awesome_rounded,
                              onPressed: () => context.router.push(
                                ChatAiRoute(
                                  initialTopic:
                                      'Phân tích sâu hơn độ hợp giữa ${signA.nameVi} và ${signB.nameVi} giúp mình nhé!',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: LiquidGlassPillButton(
                              label: 'Chia sẻ',
                              primary: false,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Đã sao chép kết quả ${signA.nameVi} × ${signB.nameVi} ($score%) ✦',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const LunaraDisclaimer(),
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

  Widget _signPickerCard({
    required String label,
    required ZodiacSignData sign,
    required VoidCallback onTap,
  }) {
    return LiquidGlassCard(
      onTap: onTap,
      borderRadius: 22,
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Text(sign.symbol, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 6),
          Text(
            '$label: ${sign.nameVi}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: LunaraTypography.label(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            'Chạm để đổi',
            style: LunaraTypography.caption(
              fontSize: 10.5,
              color: LunaraColors.accentGold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _compatAspectCard(
    String title,
    String pct,
    String badge,
    String desc,
    Color accent,
  ) {
    return LiquidGlassCard(
      borderRadius: 22,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: LunaraTypography.title(fontSize: 15.5)),
              const SizedBox(width: 8),
              LunaraBadge(text: badge, color: accent),
              const Spacer(),
              Text(
                pct,
                style: LunaraTypography.title(fontSize: 16, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(desc, style: LunaraTypography.body(fontSize: 13.5)),
        ],
      ),
    );
  }
}
