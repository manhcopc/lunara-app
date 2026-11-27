import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_user_cubit.dart';

/// 18 · Chỉ tay · Quyền riêng tư · Lunara
@RoutePage()
class PalmPrivacyScreen extends StatelessWidget {
  const PalmPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final autoDelete = context.watch<LunaraUserCubit>().state.autoDeletePalmPhoto;

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              const LunaraAppBar(
                title: 'Quyền riêng tư',
                subtitle: 'Bảo mật & Minh bạch',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                  child: Column(
                    children: [
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: LunaraColors.accentMint.withValues(alpha: 0.14),
                          border: Border.all(
                            color: LunaraColors.accentMint.withValues(alpha: 0.5),
                          ),
                        ),
                        child: const Icon(
                          Icons.verified_user_rounded,
                          size: 38,
                          color: LunaraColors.accentMint,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Ảnh bàn tay thuộc về riêng bạn',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.displayMedium(fontSize: 27),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Lunara luôn minh bạch về cách xử lý hình ảnh trước khi bạn bắt đầu hành trình.',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.body(fontSize: 14),
                      ),
                      const SizedBox(height: 18),

                      _privacyItem(
                        '🔒',
                        'Mã hóa khi truyền tải (HTTPS)',
                        'Ảnh chỉ được gửi an toàn để AI nhận diện các đường chỉ tay và trả về kết quả chuẩn xác.',
                      ),
                      const SizedBox(height: 10),
                      _privacyItem(
                        '🛡️',
                        'Không dùng để huấn luyện AI',
                        'Chúng tôi không chia sẻ hay dùng ảnh của bạn để huấn luyện mô hình khi chưa có sự đồng ý riêng.',
                      ),
                      const SizedBox(height: 10),
                      _privacyItem(
                        '🗑️',
                        'Toàn quyền xóa bất cứ lúc nào',
                        'Bạn có thể xóa từng kết quả chi tiết hoặc toàn bộ dữ liệu chỉ tay lưu trữ trong mục Tôi.',
                      ),
                      const SizedBox(height: 14),

                      LiquidGlassCard(
                        borderRadius: 22,
                        padding: const EdgeInsets.all(16),
                        goldAccent: true,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Xóa ảnh ngay sau khi phân tích',
                                        style: LunaraTypography.label(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  const LunaraBadge(
                                    text: 'Khuyên bật',
                                    color: LunaraColors.accentMint,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Chỉ lưu phần diễn giải văn bản kết quả, không lưu giữ ảnh bàn tay gốc.',
                                    style: LunaraTypography.caption(fontSize: 11.5),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: autoDelete,
                              activeThumbColor: LunaraColors.accentMint,
                              onChanged: (v) => context
                                  .read<LunaraUserCubit>()
                                  .setAutoDeletePalmPhoto(v),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Dữ liệu sinh trắc học tuân thủ tiêu chuẩn mã hóa AES-256',
                        textAlign: TextAlign.center,
                        style: LunaraTypography.caption(
                          color: LunaraColors.accentMint,
                        ),
                      ),
                      const SizedBox(height: 18),
                      LiquidGlassPillButton(
                        label: 'Tôi hiểu và tiếp tục',
                        onPressed: () => context.router.maybePop(),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Đọc Chính sách riêng tư đầy đủ',
                          style: LunaraTypography.caption(
                            color: LunaraColors.textSecondary,
                          ),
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

  Widget _privacyItem(String emoji, String title, String desc) {
    return LiquidGlassCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: LunaraTypography.label(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(desc, style: LunaraTypography.caption(fontSize: 12.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
