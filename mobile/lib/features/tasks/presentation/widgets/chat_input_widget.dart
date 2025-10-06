import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadows.dart';

/// Chat Input Widget with voice button
class ChatInputWidget extends StatefulWidget {
  final Function(String) onSend;
  final VoidCallback onVoiceStart;

  const ChatInputWidget({
    super.key,
    required this.onSend,
    required this.onVoiceStart,
  });

  @override
  State<ChatInputWidget> createState() => _ChatInputWidgetState();
}

class _ChatInputWidgetState extends State<ChatInputWidget> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _hasText = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSend(text);
      _controller.clear();
    }
  }

  void _handleVoice() {
    setState(() {
      _isRecording = !_isRecording;
    });
    widget.onVoiceStart();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundWhite.withOpacity(0),
            AppColors.backgroundWhite.withOpacity(0.98),
          ],
          stops: const [0.0, 0.3],
        ),
      ),
      child:
          Container(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Text Input Field
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundWhite,
                              borderRadius: BorderRadius.circular(
                                AppRadius.xxlarge,
                              ),
                              border: Border.all(
                                color: _hasText
                                    ? AppColors.primaryPurple.withOpacity(0.3)
                                    : AppColors.border.withOpacity(0.5),
                                width: 2,
                              ),
                              boxShadow: AppShadows.chatInputShadowActive(
                                _hasText,
                              ),
                            ),
                            child: Stack(
                              children: [
                                TextField(
                                  controller: _controller,
                                  decoration: InputDecoration(
                                    hintText: 'Tell STEPH what to do...',
                                    hintStyle: AppTypography.bodyRegular
                                        .copyWith(
                                          color: AppColors.textTertiary,
                                        ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.md + 4,
                                      vertical: AppSpacing.md,
                                    ),
                                  ),
                                  style: AppTypography.bodyRegular,
                                  maxLines: null,
                                  textInputAction: TextInputAction.send,
                                  onSubmitted: (_) => _handleSend(),
                                ),
                                // Gradient underline animation
                                if (_hasText)
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child:
                                        Container(
                                          height: 2,
                                          decoration: const BoxDecoration(
                                            gradient: AppColors.primaryGradient,
                                          ),
                                        ).animate().scaleX(
                                          begin: 0,
                                          end: 1,
                                          duration: 300.ms,
                                          alignment: Alignment.centerLeft,
                                        ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm + 4),

                        // Send/Voice Button
                        _hasText
                            ? _SendButton(onPressed: _handleSend)
                            : _VoiceButton(
                                onPressed: _handleVoice,
                                isRecording: _isRecording,
                              ),
                      ],
                    ),

                    // Helper text
                    if (!_hasText)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child:
                            Text(
                                  'Type or tap the mic to chat with STEPH',
                                  style: AppTypography.labelSmall.copyWith(
                                    fontSize: 12,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                                .animate()
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: -0.2, end: 0, duration: 400.ms),
                      ),
                  ],
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 600.ms)
              .slideY(begin: 1, end: 0, duration: 600.ms, delay: 600.ms),
    );
  }
}

/// Send Button Widget
class _SendButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _SendButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: AppRadius.fullRadius,
            child: Ink(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: AppColors.buttonGradient,
                borderRadius: AppRadius.fullRadius,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPurple.withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                LucideIcons.send,
                color: AppColors.textWhite,
                size: 20,
              ),
            ),
          ),
        )
        .animate()
        .scale(
          begin: const Offset(0, 0),
          end: const Offset(1, 1),
          duration: 300.ms,
          curve: Curves.elasticOut,
        )
        .rotate(begin: -180 * 3.14159 / 180, end: 0, duration: 300.ms);
  }
}

/// Voice Button Widget with pulsing animation
class _VoiceButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isRecording;

  const _VoiceButton({required this.onPressed, required this.isRecording});

  @override
  Widget build(BuildContext context) {
    return Stack(
          alignment: Alignment.center,
          children: [
            // Pulsing glow effect (always present)
            Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: AppColors.buttonGradient,
                    shape: BoxShape.circle,
                  ),
                )
                .animate(onPlay: (controller) => controller.repeat())
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.2, 1.2),
                  duration: 2500.ms,
                  curve: Curves.easeInOut,
                )
                .fadeOut(begin: 0.3, duration: 2500.ms),

            // Recording pulse (when recording)
            if (isRecording)
              Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: AppColors.buttonGradient,
                      shape: BoxShape.circle,
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.5, 1.5),
                    duration: 1500.ms,
                  )
                  .fadeOut(begin: 0.5, duration: 1500.ms),

            // Main button
            Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onPressed,
                    borderRadius: AppRadius.fullRadius,
                    child: Ink(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppColors.buttonGradient,
                        shape: BoxShape.circle,
                        boxShadow: AppShadows.fabShadow,
                      ),
                      child:
                          Icon(
                                LucideIcons.mic,
                                color: AppColors.textWhite,
                                size: isRecording ? 24 : 20,
                              )
                              .animate(target: isRecording ? 1 : 0)
                              .scale(
                                begin: const Offset(1, 1),
                                end: const Offset(1.2, 1.2),
                                duration: 800.ms,
                                curve: Curves.easeInOut,
                              ),
                    ),
                  ),
                )
                .animate(onPlay: (controller) => controller.repeat())
                .moveY(
                  begin: 0,
                  end: -3,
                  duration: 2000.ms,
                  curve: Curves.easeInOut,
                )
                .then()
                .moveY(
                  begin: -3,
                  end: 0,
                  duration: 2000.ms,
                  curve: Curves.easeInOut,
                ),
          ],
        )
        .animate()
        .scale(
          begin: const Offset(0, 0),
          end: const Offset(1, 1),
          duration: 300.ms,
          delay: 100.ms,
          curve: Curves.elasticOut,
        )
        .rotate(
          begin: 180 * 3.14159 / 180,
          end: 0,
          duration: 300.ms,
          delay: 100.ms,
        );
  }
}
