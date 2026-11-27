import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_painters.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';

/// 22 · Tarot · Kết quả · Lunara
@RoutePage()
class TarotResultScreen extends StatefulWidget {
  final int cardIndex;
  final String spreadTitle;

  const TarotResultScreen({
    super.key,
    this.cardIndex = 17,
    this.spreadTitle = 'Lá bài hôm nay',
  });

  @override
  State<TarotResultScreen> createState() => _TarotResultScreenState();
}

class _TarotResultScreenState extends State<TarotResultScreen> {
  bool _saved = false;
  bool _listening = false;

  @override
  Widget build(BuildContext context) {
    final card = LunaraMockData.all78TarotCards[
        widget.cardIndex.clamp(0, LunaraMockData.all78TarotCards.length - 1)];

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.tarotDeep,
        child: SafeArea(
          child: Column(
            children: [
              LunaraAppBar(
                title: widget.spreadTitle,
                subtitle: 'Lá xuôi (Upright)',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
                  child: Column(
                    children: [
                      // Glowing Tarot Card Centerpiece
                      TarotCardVisual(
                        numeral: card.numeral,
                        titleEn: card.nameEn,
                        titleVi: card.nameVi,
                        symbol: card.symbol,
                        width: 190,
                        height: 286,
                        selected: true,
                      ),
                      const SizedBox(height: 18),
                      const LunaraBadge(
                        text: 'Lá xuôi (Upright)',
                        color: LunaraColors.accentMint,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${card.nameEn} · ${card.nameVi}',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.displayMedium(fontSize: 28),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Lá bài thứ ${card.index} · ${card.suitVi}',
                        style: LunaraTypography.caption(
                          color: LunaraColors.accentViolet,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Keyword chips
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: card.keywords
                            .map(
                              (k) => LiquidGlassChip(
                                label: k,
                                selected: true,
                                accentColor: LunaraColors.accentGold,
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 18),

                      // Message Card
                      LiquidGlassCard(
                        borderRadius: 26,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '✦ Thông điệp dành cho bạn',
                              style: LunaraTypography.title(
                                fontSize: 16,
                                color: LunaraColors.accentGold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              card.message,
                              style: LunaraTypography.body(
                                fontSize: 14.5,
                                color: LunaraColors.textPrimary,
                              ),
                            ),
                            const Divider(height: 24),
                            Text(
                              'Lời khuyên hôm nay',
                              style: LunaraTypography.label(
                                color: LunaraColors.accentCyan,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              card.advice,
                              style: LunaraTypography.body(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Action row: Nghe · Hỏi AI thêm · Lưu
                      Row(
                        children: [
                          Expanded(
                            child: LiquidGlassPillButton(
                              label: _listening ? 'Đang đọc' : 'Nghe',
                              primary: false,
                              height: 46,
                              leadingIcon: _listening
                                  ? Icons.graphic_eq_rounded
                                  : Icons.volume_up_rounded,
                              onPressed: () =>
                                  setState(() => _listening = !_listening),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: LiquidGlassPillButton(
                              label: 'Hỏi AI thêm',
                              height: 46,
                              leadingIcon: Icons.auto_awesome_rounded,
                              onPressed: () => context.router.push(
                                ChatAiRoute(
                                  initialTopic:
                                      'Lá ${card.nameEn} (${card.nameVi}) hôm nay muốn nhắn nhủ điều gì cho mình?',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () => setState(() => _saved = !_saved),
                            child: Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _saved
                                    ? LunaraColors.accentGold.withValues(alpha: 0.22)
                                    : Colors.white.withValues(alpha: 0.08),
                                border: Border.all(
                                  color: _saved
                                      ? LunaraColors.accentGold
                                      : Colors.white.withValues(alpha: 0.16),
                                ),
                              ),
                              child: Icon(
                                _saved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: _saved
                                    ? LunaraColors.accentGold
                                    : LunaraColors.textPrimary,
                              ),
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
}
