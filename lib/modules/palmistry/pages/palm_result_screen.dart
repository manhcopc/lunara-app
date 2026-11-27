import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_painters.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_mock_data.dart';

/// 16 · Chỉ tay · Kết quả · Lunara
@RoutePage()
class PalmResultScreen extends StatefulWidget {
  final String handSide;
  const PalmResultScreen({super.key, this.handSide = 'Tay trái'});

  @override
  State<PalmResultScreen> createState() => _PalmResultScreenState();
}

class _PalmResultScreenState extends State<PalmResultScreen> {
  int _selectedTab = 0; // 0..3 = 4 lines, 4 = Tổng quan

  @override
  Widget build(BuildContext context) {
    final isOverview = _selectedTab == 4;
    final currentLine =
        isOverview ? LunaraMockData.palmLines.first : LunaraMockData.palmLines[_selectedTab];

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.palmistryWarm,
        child: SafeArea(
          child: Column(
            children: [
              LunaraAppBar(
                title: 'Kết quả chỉ tay',
                subtitle: '${widget.handSide} · Đã đối chiếu',
                trailing: const LunaraBadge(
                  text: '99.4%',
                  color: LunaraColors.accentMint,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Interactive Hand Diagram Card
                      LiquidGlassCard(
                        borderRadius: 26,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  isOverview
                                      ? 'Đang xem: Tổng quan 4 đường'
                                      : 'Đang xem: ${currentLine.shortLabel}',
                                  style: LunaraTypography.label(
                                    color: LunaraColors.accentGold,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  'Độ rõ nét 99.4%',
                                  style: LunaraTypography.caption(
                                    color: LunaraColors.accentMint,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            PalmOverlayWidget(
                              size: 196,
                              activeLineIndex: isOverview ? -1 : _selectedTab,
                            ),
                            Text(
                              'Nhấn vào thẻ bên dưới để xem chi tiết từng đường vân',
                              style: LunaraTypography.caption(fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 5 Line selector chips
                      SizedBox(
                        height: 38,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (var i = 0; i < LunaraMockData.palmLines.length; i++) ...[
                              LiquidGlassChip(
                                label: LunaraMockData.palmLines[i].shortLabel,
                                selected: _selectedTab == i,
                                accentColor: LunaraMockData.palmLines[i].color,
                                onTap: () => setState(() => _selectedTab = i),
                              ),
                              const SizedBox(width: 8),
                            ],
                            LiquidGlassChip(
                              label: 'Tổng quan',
                              selected: isOverview,
                              accentColor: LunaraColors.accentViolet,
                              onTap: () => setState(() => _selectedTab = 4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Detail Reading Card
                      if (!isOverview)
                        LiquidGlassCard(
                          borderRadius: 26,
                          padding: const EdgeInsets.all(20),
                          borderColor: currentLine.color.withValues(alpha: 0.45),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  LunaraBadge(
                                    text: currentLine.shapeBadge,
                                    color: currentLine.color,
                                  ),
                                  const Icon(
                                    Icons.auto_awesome_rounded,
                                    color: LunaraColors.accentGold,
                                    size: 18,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                currentLine.title,
                                style: LunaraTypography.displaySmall(fontSize: 23),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                currentLine.subtitle,
                                style: LunaraTypography.serifItalic(
                                  fontSize: 15,
                                  color: currentLine.color,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: Colors.white.withValues(alpha: 0.05),
                                ),
                                child: Text(
                                  '✦ Đặc điểm: ${currentLine.feature}',
                                  style: LunaraTypography.caption(
                                    color: LunaraColors.textPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                currentLine.description,
                                style: LunaraTypography.body(
                                  fontSize: 14,
                                  color: LunaraColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 14),
                              _highlightBox(
                                'Điểm sáng',
                                currentLine.strength,
                                LunaraColors.accentMint,
                              ),
                              const SizedBox(height: 10),
                              _highlightBox(
                                'Lời khuyên từ Lunara',
                                currentLine.advice,
                                LunaraColors.accentGold,
                              ),
                            ],
                          ),
                        )
                      else
                        LiquidGlassCard(
                          borderRadius: 26,
                          padding: const EdgeInsets.all(20),
                          goldAccent: true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const LunaraBadge(text: 'Báo cáo hòa hợp 4 đường chỉ'),
                              const SizedBox(height: 12),
                              Text(
                                'Cân bằng & Trực giác sâu sắc',
                                style: LunaraTypography.displaySmall(fontSize: 23),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Trí lực vững vàng kết hợp cùng dòng chảy sinh mệnh bền bỉ và trái tim giàu thấu cảm tạo nên một tổng thể rất hài hòa. Bạn có khả năng lắng nghe người khác nhưng vẫn giữ được bản lĩnh riêng.',
                                style: LunaraTypography.body(
                                  fontSize: 14,
                                  color: LunaraColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 18),
                      LiquidGlassPillButton(
                        label: 'Hỏi AI về bàn tay này',
                        trailingIcon: Icons.arrow_forward_rounded,
                        onPressed: () => context.router.push(
                          ChatAiRoute(
                            initialTopic:
                                'Giải thích sâu hơn về ${currentLine.shortLabel} trên ${widget.handSide} của mình nhé?',
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      LiquidGlassPillButton(
                        label: 'Quét lại bàn tay',
                        primary: false,
                        leadingIcon: Icons.refresh_rounded,
                        onPressed: () => context.router.replace(
                          PalmCameraRoute(handSide: widget.handSide),
                        ),
                      ),
                      const LunaraDisclaimer(
                        customText:
                            'Nội dung mang tính giải trí và gợi mở, không thay thế lời khuyên chuyên môn. Dữ liệu bàn tay được bảo mật tuyệt đối trên thiết bị của bạn.',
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

  Widget _highlightBox(String label, String text, Color accent) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: accent.withValues(alpha: 0.10),
        border: Border.all(color: accent.withValues(alpha: 0.30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: LunaraTypography.caption(
              color: accent,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            text,
            style: LunaraTypography.body(
              fontSize: 13.5,
              color: LunaraColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
