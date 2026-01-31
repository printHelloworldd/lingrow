// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';
import 'package:lingrow/core/presentation/state/app_bloc.dart';
import 'package:lingrow/core/presentation/widgets/custom_text_button.dart';

import 'package:lingrow/feature/Card/domain/entity/card_entity.dart';
import 'package:lingrow/feature/Card/presentation/state/card_bloc.dart';
import 'package:lingrow/feature/Card/presentation/widget/card_widget.dart';
import 'package:lottie/lottie.dart';

class PracticePage extends StatefulWidget {
  final List<CardEntity> cards;

  const PracticePage({super.key, required this.cards});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage>
    with SingleTickerProviderStateMixin {
  double _topGlowOpacity = 0.0;
  double _bottomGlowOpacity = 0.0;

  late List<CardWidget> cards;

  bool isEnd = false;
  bool isDragging = false;

  OverlayEntry? _overlayEntry;

  final GlobalKey<_TipsOverlayWidgetState> _overlayKey = GlobalKey();
  Timer? _autoHideTimer;

  @override
  void initState() {
    super.initState();
    cards = widget.cards.map((card) => CardWidget(card: card)).toList();

    // Shows tooltips once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showTipsOverlay(autoHideSeconds: 5);
    });
  }

  @override
  void dispose() {
    _autoHideTimer?.cancel();
    _removeOverlayImmediate();
    super.dispose();
  }

  void _showTipsOverlay({int? autoHideSeconds}) {
    if (_overlayEntry != null) return;

    final overlay = Overlay.of(context);

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 32,
        left: 16,
        right: 16,
        child: IgnorePointer(
          ignoring: true, // Ignores events down
          child: Material(
            color: Colors.transparent,
            child: TipsOverlayWidget(
              key: _overlayKey,
              onHidden: () {
                _removeOverlayImmediate();
              },
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);

    // Auto hides after N seconds
    if (autoHideSeconds != null && autoHideSeconds > 0) {
      _autoHideTimer?.cancel();
      _autoHideTimer = Timer(Duration(seconds: autoHideSeconds), () {
        _hideTipsOverlay();
      });
    }
  }

  void _hideTipsOverlay() {
    if (_overlayEntry == null) return;

    _overlayKey.currentState?.hide();
  }

  void _removeOverlayImmediate() {
    _autoHideTimer?.cancel();
    if (_overlayEntry != null) {
      try {
        _overlayEntry?.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme appTextTheme = context.theme.textTheme;
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      appBar: !isDragging
          ? AppBar(
              leading: IconButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  }
                },
                icon: SvgPicture.asset(
                  "assets/icons/pixelart/svg/arrow-left.svg",
                  color: appColors.primary,
                ),
              ),
            )
          : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: isEnd
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Lottie.asset("assets/animation/trophy.json", repeat: false),
                    Text(
                      "Great job! You’ve reviewed all your cards.",
                      textAlign: TextAlign.center,
                      style: appTextTheme.headlineLarge,
                    ),
                    SizedBox(height: 32),
                    CustomTextButton(
                      text: "I deserve a coffee",
                      onTap: () {
                        _hideTipsOverlay();
                        context.pop();
                      },
                    ),
                  ],
                )
              : Stack(
                  children: [
                    // Upper glow
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: AnimatedOpacity(
                          duration: Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          opacity: _topGlowOpacity,
                          child: Container(
                            height: 25,
                            decoration: BoxDecoration(
                              // borderRadius: BorderRadius.circular(32),
                              gradient: RadialGradient(
                                center: Alignment.topCenter,
                                radius: 1.5,
                                colors: [
                                  Color(0xFF4CAF50).withOpacity(0.9),
                                  Color(0xFF81C784).withOpacity(0.5),
                                  Colors.transparent,
                                ],
                                stops: [0.0, 0.4, 1.0],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.green.withOpacity(0.5),
                                  blurRadius: 40,
                                  spreadRadius: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Lower glow
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: AnimatedOpacity(
                          duration: Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          opacity: _bottomGlowOpacity,
                          child: Container(
                            height: 25,
                            decoration: BoxDecoration(
                              // borderRadius: BorderRadius.circular(32),
                              gradient: RadialGradient(
                                center: Alignment.topCenter,
                                radius: 1.5,
                                colors: [
                                  Color.fromARGB(
                                    255,
                                    175,
                                    76,
                                    76,
                                  ).withOpacity(0.9),
                                  Color.fromARGB(
                                    255,
                                    189,
                                    92,
                                    92,
                                  ).withOpacity(0.5),
                                  Colors.transparent,
                                ],
                                stops: [0.0, 0.4, 1.0],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withOpacity(0.5),
                                  blurRadius: 40,
                                  spreadRadius: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTapDown: (_) {
                          _hideTipsOverlay();
                        },
                        onTapMove: (_) {
                          _hideTipsOverlay();
                        },
                        onLongPressUp: () {
                          Future.delayed(const Duration(milliseconds: 100), () {
                            _showTipsOverlay(autoHideSeconds: 5);
                          });
                        },
                        onLongPressCancel: () {
                          Future.delayed(const Duration(milliseconds: 100), () {
                            _showTipsOverlay(autoHideSeconds: 5);
                          });
                        },
                        onTapUp: (details) {
                          Future.delayed(const Duration(milliseconds: 100), () {
                            _showTipsOverlay(autoHideSeconds: 5);
                          });
                        },
                        onTapCancel: () {
                          Future.delayed(const Duration(milliseconds: 100), () {
                            _showTipsOverlay(autoHideSeconds: 5);
                          });
                        },
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height / 2,
                          child: CardSwiper(
                            onSwipeDirectionChange:
                                (horizontalDirection, verticalDirection) {
                                  setState(() {
                                    // Increases the glow when swiping
                                    if (verticalDirection ==
                                        CardSwiperDirection.top) {
                                      isDragging = true;
                                      _bottomGlowOpacity = 0.0;
                                      _topGlowOpacity = 0.6;
                                    } else if (verticalDirection ==
                                        CardSwiperDirection.bottom) {
                                      isDragging = true;
                                      _topGlowOpacity = 0.0;
                                      _bottomGlowOpacity = 0.6;
                                    } else if (horizontalDirection ==
                                            CardSwiperDirection.none &&
                                        verticalDirection ==
                                            CardSwiperDirection.none) {
                                      isDragging = false;
                                      _topGlowOpacity = 0.0;
                                      _bottomGlowOpacity = 0.0;
                                    }
                                  });
                                },
                            onSwipe: (previousIndex, currentIndex, direction) {
                              final card = cards[previousIndex];

                              if (direction == CardSwiperDirection.top) {
                                setState(() => _topGlowOpacity = 1.0);
                                Future.delayed(Duration(milliseconds: 400), () {
                                  if (mounted) {
                                    setState(() => _topGlowOpacity = 0.0);
                                  }
                                });

                                context.read<CardBloc>().add(
                                  UpdateCard(
                                    card: card.card,
                                    cards:
                                        context.read<CardBloc>().cards ??
                                        context.read<AppBloc>().cards ??
                                        [],
                                  ),
                                );
                              } else if (direction ==
                                  CardSwiperDirection.bottom) {
                                setState(() => _bottomGlowOpacity = 1.0);
                                Future.delayed(Duration(milliseconds: 400), () {
                                  if (mounted) {
                                    setState(() => _bottomGlowOpacity = 0.0);
                                  }
                                });

                                setState(() {
                                  cards.add(card);
                                });
                              }
                              return true;
                            },
                            cardsCount: cards.length,
                            allowedSwipeDirection:
                                AllowedSwipeDirection.symmetric(vertical: true),
                            isLoop: false,
                            onEnd: () {
                              setState(() {
                                isEnd = true;
                              });
                            },
                            cardBuilder:
                                (
                                  context,
                                  index,
                                  percentThresholdX,
                                  percentThresholdY,
                                ) => cards[index],
                          ),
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

class TipsOverlayWidget extends StatefulWidget {
  final VoidCallback onHidden;

  const TipsOverlayWidget({super.key, required this.onHidden});

  @override
  State<TipsOverlayWidget> createState() => _TipsOverlayWidgetState();
}

class _TipsOverlayWidgetState extends State<TipsOverlayWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
    _ctrl.forward();
  }

  void hide() {
    if (!_ctrl.isAnimating && _ctrl.value > 0) {
      _ctrl.reverse().then((_) {
        try {
          widget.onHidden();
        } catch (_) {}
      });
    } else if (_ctrl.isAnimating) {
      _ctrl.reverse().then((_) {
        try {
          widget.onHidden();
        } catch (_) {}
      });
    } else {
      try {
        widget.onHidden();
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium;

    return FadeTransition(
      opacity: _opacity,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      "assets/icons/pixelart/svg/arrow-left.svg",
                      color: Colors.white,
                      height: 18,
                      width: 18,
                    ),
                    const SizedBox(width: 8),
                    SvgPicture.asset(
                      "assets/icons/pixelart/svg/arrow-right.svg",
                      color: Colors.white,
                      height: 18,
                      width: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      // "Swipe left/right — show translation",
                      "Show translation",
                      style: textStyle?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      "assets/icons/pixelart/svg/arrow-up.svg",
                      color: Colors.white,
                      height: 18,
                      width: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      // "Swipe up — I knew it",
                      "I knew it",
                      style: textStyle?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      "assets/icons/pixelart/svg/arrow-down.svg",
                      color: Colors.white,
                      height: 18,
                      width: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      // "Swipe down — repeat later",
                      "Repeat later",
                      style: textStyle?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
