import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_painters.dart';
import '../../../shared/lunara/lunara_typography.dart';

/// 15 · Chỉ tay · Đang phân tích · Lunara
@RoutePage()
class PalmAnalyzingScreen extends StatefulWidget {
  final String handSide;
  const PalmAnalyzingScreen({super.key, this.handSide = 'Tay trái'});

  @override
  State<PalmAnalyzingScreen> createState() => _PalmAnalyzingScreenState();
}

class _PalmAnalyzingScreenState extends State<PalmAnalyzingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scanCtrl;
  Timer? _doneTimer;

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _doneTimer = Timer(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      context.router.replace(PalmResultRoute(handSide: widget.handSide));
    });
  }

  @override
  void dispose() {
    _doneTimer?.cancel();
    _scanCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        mood: CosmicMood.palmistryWarm,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    LunaraBadge(text: '${widget.handSide} · Đã chụp'),
                    const LunaraBadge(
                      text: 'ĐỘ KHỚP VÂN 99.4%',
                      color: LunaraColors.accentCyan,
                    ),
                  ],
                ),
                const Spacer(),
                AnimatedBuilder(
                  animation: _scanCtrl,
                  builder: (context, _) {
                    return PalmOverlayWidget(
                      size: 240,
                      scanProgress: _scanCtrl.value,
                    );
                  },
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: const [
                    LiquidGlassChip(
                      label: 'Tâm đạo',
                      selected: true,
                      accentColor: LunaraColors.accentRose,
                    ),
                    LiquidGlassChip(
                      label: 'Trí đạo',
                      selected: true,
                      accentColor: LunaraColors.accentCyan,
                    ),
                    LiquidGlassChip(
                      label: 'Sinh đạo',
                      selected: true,
                      accentColor: LunaraColors.accentMint,
                    ),
                    LiquidGlassChip(
                      label: 'Vận mệnh',
                      selected: true,
                      accentColor: LunaraColors.accentGold,
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  'Đang đọc các đường chỉ tay của bạn…',
                  textAlign: TextAlign.center,
                  style: LunaraTypography.displaySmall(fontSize: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  'Nhận diện  •  Dò 4 đường chính  •  Tổng hợp diễn giải',
                  textAlign: TextAlign.center,
                  style: LunaraTypography.caption(
                    color: LunaraColors.accentGold,
                  ),
                ),
                const Spacer(),
                Text(
                  'Dữ liệu bảo mật & mã hoá ngay trên thiết bị',
                  style: LunaraTypography.caption(),
                ),
                const SizedBox(height: 12),
                LiquidGlassPillButton(
                  label: 'Hủy quét',
                  primary: false,
                  onPressed: () => context.router.maybePop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
