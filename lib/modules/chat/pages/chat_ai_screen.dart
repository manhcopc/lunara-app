import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app/app_router.dart';
import '../../../shared/lunara/lunara_colors.dart';
import '../../../shared/lunara/lunara_glass.dart';
import '../../../shared/lunara/lunara_typography.dart';
import '../../lunara_data/lunara_user_cubit.dart';

class _ChatMessage {
  final bool isUser;
  final String text;
  final String time;
  const _ChatMessage({
    required this.isUser,
    required this.text,
    required this.time,
  });
}

/// 09 · Chat AI · Lunara
@RoutePage()
class ChatAiScreen extends StatefulWidget {
  final String? initialTopic;
  const ChatAiScreen({super.key, this.initialTopic});

  @override
  State<ChatAiScreen> createState() => _ChatAiScreenState();
}

class _ChatAiScreenState extends State<ChatAiScreen> {
  final TextEditingController _inputCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();
  bool _isThinking = false;

  late final List<_ChatMessage> _messages;

  static const _quickPrompts = [
    '♥ Lời khuyên tình yêu tuần này?',
    '✦ Lá The Lovers nói gì về công việc?',
    '🌙 Màu may mắn hôm nay?',
  ];

  @override
  void initState() {
    super.initState();
    final name = context.read<LunaraUserCubit>().state.name;
    _messages = [
      _ChatMessage(
        isUser: false,
        text:
            'Chào $name, mình đã xem qua đường Tâm đạo dài, sâu của bạn cùng lá The Lovers hôm nay.\n\nHai tín hiệu này đều gợi ý rằng bạn đang đứng trước một giai đoạn kết nối cảm xúc rất chân thành. Bạn muốn hỏi sâu hơn về điều gì?',
        time: '21:14',
      ),
      const _ChatMessage(
        isUser: true,
        text: 'Đường Tâm đạo rẽ nhánh cuối đường có ý nghĩa gì vậy?',
        time: '21:14',
      ),
      const _ChatMessage(
        isUser: false,
        text:
            'Nhánh nhỏ hướng lên trên thường gợi mở khả năng cân bằng giữa lý trí và cảm xúc.\n\nBạn có xu hướng yêu hết mình nhưng vẫn giữ được sự tinh tế để bảo vệ bình yên cho bản thân.',
        time: '21:15',
      ),
    ];
    if (widget.initialTopic != null && widget.initialTopic!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendMessage(widget.initialTopic!);
      });
    }
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendMessage(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || _isThinking) return;

    final cubit = context.read<LunaraUserCubit>();
    if (!cubit.state.isPremium && cubit.state.freeChatRemaining <= 0) {
      context.router.push(const PremiumRoute());
      return;
    }

    _inputCtrl.clear();
    cubit.decrementFreeChat();

    setState(() {
      _messages.add(_ChatMessage(isUser: true, text: text, time: 'Vừa xong'));
      _isThinking = true;
    });
    _scrollToBottom();

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;

    setState(() {
      _isThinking = false;
      _messages.add(
        _ChatMessage(
          isUser: false,
          text:
              'Từ góc nhìn chiêm tinh và năng lượng Song Ngư hôm nay, điều bạn hỏi về “$text” gợi mở một nhịp chuyển dịu dàng. Hãy lắng nghe trực giác đầu tiên và đừng vội ép mình phải có câu trả lời ngay trong tối nay nhé ✦',
          time: 'Vừa xong',
        ),
      );
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<LunaraUserCubit>().state;

    return Scaffold(
      backgroundColor: LunaraColors.bgVoid,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              LunaraAppBar(
                title: 'Trợ lý Lunara',
                subtitle: 'Luôn lắng nghe · Giải trí & gợi mở',
                trailing: GestureDetector(
                  onTap: () => context.router.push(const PremiumRoute()),
                  child: const LunaraBadge(text: '✦ AI'),
                ),
              ),

              // Active Context Chips
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: const [
                    LiquidGlassChip(
                      label: '✋ Chỉ tay của bạn',
                      selected: true,
                      accentColor: LunaraColors.accentGold,
                    ),
                    SizedBox(width: 8),
                    LiquidGlassChip(
                      label: '✨ Lá The Lovers',
                      selected: true,
                      accentColor: LunaraColors.accentViolet,
                    ),
                    SizedBox(width: 8),
                    LiquidGlassChip(
                      label: '♓ Song Ngư',
                      selected: true,
                      accentColor: LunaraColors.accentCyan,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Chat messages
              Expanded(
                child: ListView.builder(
                  controller: _scrollCtrl,
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                  itemCount: _messages.length + (_isThinking ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (_isThinking && index == _messages.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: LunaraColors.accentGold,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Lunara đang suy ngẫm...',
                              style: LunaraTypography.caption(
                                color: LunaraColors.accentGold,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    final m = _messages[index];
                    return Align(
                      alignment:
                          m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.80,
                        ),
                        child: LiquidGlassCard(
                          borderRadius: 22,
                          padding: const EdgeInsets.all(14),
                          goldAccent: m.isUser,
                          tintColor: m.isUser ? LunaraColors.accentGold : null,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                m.text,
                                style: LunaraTypography.body(
                                  fontSize: 14,
                                  color: LunaraColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Text(
                                  m.time,
                                  style: LunaraTypography.caption(fontSize: 10.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Quota banner
              if (!user.isPremium)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: GestureDetector(
                    onTap: () => context.router.push(const PremiumRoute()),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: LunaraColors.accentGold.withValues(alpha: 0.10),
                        border: Border.all(
                          color: LunaraColors.accentGold.withValues(alpha: 0.30),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Còn ${user.freeChatRemaining}/5 lượt hỏi miễn phí hôm nay',
                            style: LunaraTypography.caption(
                              color: LunaraColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Mở thêm với Premium ✦',
                            style: LunaraTypography.caption(
                              color: LunaraColors.accentGold,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // Quick prompts
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _quickPrompts.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, i) => LiquidGlassChip(
                    label: _quickPrompts[i],
                    onTap: () => _sendMessage(_quickPrompts[i]),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Input bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputCtrl,
                        style: LunaraTypography.body(
                          fontSize: 14,
                          color: LunaraColors.textPrimary,
                        ),
                        onSubmitted: _sendMessage,
                        decoration: InputDecoration(
                          hintText: 'Hỏi Lunara về lá bài, chỉ tay hoặc hôm nay...',
                          hintStyle: LunaraTypography.caption(fontSize: 13),
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: 0.08),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(
                              color: LunaraColors.accentGold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _sendMessage(_inputCtrl.text),
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              LunaraColors.accentGoldLight,
                              LunaraColors.accentGold,
                            ],
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_upward_rounded,
                          color: LunaraColors.textOnGold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
