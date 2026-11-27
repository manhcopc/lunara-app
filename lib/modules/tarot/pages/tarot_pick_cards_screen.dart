import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_painters.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';

/// 21 · Tarot · Chọn bài · Lunara
@RoutePage()
class TarotPickCardsScreen extends StatefulWidget {
  final String spreadId;
  const TarotPickCardsScreen({super.key, this.spreadId = 'love_3'});

  @override
  State<TarotPickCardsScreen> createState() => _TarotPickCardsScreenState();
}

class _TarotPickCardsScreenState extends State<TarotPickCardsScreen> {
  final List<int> _pickedCardIndices = [];
  int _shuffleSeed = 0;

  TarotSpreadData get _spread => LunaraMockData.tarotSpreads.firstWhere(
        (s) => s.id == widget.spreadId,
        orElse: () => LunaraMockData.tarotSpreads[1],
      );

  void _pickDeckCard(int deckPosition) {
    if (_pickedCardIndices.contains(deckPosition)) return;
    if (_pickedCardIndices.length >= _spread.cardCount) return;

    setState(() => _pickedCardIndices.add(deckPosition));

    if (_pickedCardIndices.length == _spread.cardCount) {
      Future.delayed(const Duration(milliseconds: 450), () {
        if (!mounted) return;
        context.router.replace(
          TarotResultRoute(
            cardIndex: (17 + _shuffleSeed) % 22,
            spreadTitle: '${_spread.badge} · ${_spread.title}',
          ),
        );
      });
    }
  }

  void _shuffle() {
    setState(() {
      _pickedCardIndices.clear();
      _shuffleSeed = Random().nextInt(22);
    });
  }

  @override
  Widget build(BuildContext context) {
    final spread = _spread;

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.tarotDeep,
        child: SafeArea(
          child: Column(
            children: [
              LunaraAppBar(
                title: '${spread.badge} ● ${spread.title}',
                subtitle: 'Chọn bài theo trực giác',
                trailing: LiquidGlassChip(
                  label: 'Xào lại',
                  selected: true,
                  onTap: _shuffle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Column(
                  children: [
                    Text(
                      'Tập trung vào câu hỏi của bạn',
                      textAlign: TextAlign.center,
                      style: LunaraTypography.displaySmall(fontSize: 24),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Vuốt nhẹ dải bài và chạm chọn ${spread.cardCount} lá theo trực giác tĩnh lặng.',
                      textAlign: TextAlign.center,
                      style: LunaraTypography.body(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Selected slots row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(spread.cardCount, (i) {
                    final filled = i < _pickedCardIndices.length;
                    final isCurrent = i == _pickedCardIndices.length;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 240),
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: filled
                                    ? LunaraColors.accentGold.withValues(alpha: 0.16)
                                    : Colors.white.withValues(alpha: 0.05),
                                border: Border.all(
                                  color: filled || isCurrent
                                      ? LunaraColors.accentGold
                                      : Colors.white.withValues(alpha: 0.16),
                                  width: isCurrent ? 1.5 : 1,
                                ),
                              ),
                              child: Center(
                                child: filled
                                    ? const Icon(
                                        Icons.check_circle_rounded,
                                        color: LunaraColors.accentGold,
                                        size: 28,
                                      )
                                    : Text(
                                        '${i + 1}',
                                        style: LunaraTypography.displaySmall(
                                          color: isCurrent
                                              ? LunaraColors.accentGold
                                              : LunaraColors.textTertiary,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              spread.slotLabels[i],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: LunaraTypography.caption(
                                fontSize: 11,
                                color: filled || isCurrent
                                    ? LunaraColors.accentGold
                                    : LunaraColors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const Spacer(),

              // Swipeable Tarot Deck Carousel
              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: 14,
                  itemBuilder: (context, index) {
                    final picked = _pickedCardIndices.contains(index);
                    return GestureDetector(
                      onTap: () => _pickDeckCard(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: EdgeInsets.only(
                          right: 12,
                          top: picked ? 0 : 22,
                          bottom: picked ? 22 : 0,
                        ),
                        child: Opacity(
                          opacity: picked ? 0.35 : 1.0,
                          child: TarotCardVisual(
                            faceDown: true,
                            width: 136,
                            height: 210,
                            selected: !picked && index == 2,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Đã chọn ${_pickedCardIndices.length}/${spread.cardCount} lá · Chạm vào lá bài bạn thấy thu hút',
                style: LunaraTypography.caption(color: LunaraColors.accentGold),
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }
}
