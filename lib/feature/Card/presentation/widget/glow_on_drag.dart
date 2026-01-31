import 'package:flutter/material.dart';

class GlowOnDrag extends StatefulWidget {
  final Widget child;
  final double glowHeight;
  final Color glowColor;
  final double maxGlowOpacity;
  final VoidCallback? onDragEnd;

  const GlowOnDrag({
    super.key,
    required this.child,
    this.glowHeight = 120,
    this.glowColor = Colors.blueAccent,
    this.maxGlowOpacity = 0.8,
    this.onDragEnd,
  });

  @override
  State<GlowOnDrag> createState() => _GlowOnDragState();
}

class _GlowOnDragState extends State<GlowOnDrag> {
  double _dragOffset = 0;

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset -= details.delta.dy;
      if (_dragOffset < 0) _dragOffset = 0;
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    setState(() => _dragOffset = 0);
    widget.onDragEnd?.call();
  }

  @override
  Widget build(BuildContext context) {
    final glowOpacity = (_dragOffset / 200).clamp(0.0, 1.0);

    return Stack(
      children: [
        /// Top glow (appears when dragged up)
        AnimatedOpacity(
          opacity: glowOpacity,
          duration: const Duration(milliseconds: 200),
          child: Container(
            height: widget.glowHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  widget.glowColor.withOpacity(widget.maxGlowOpacity),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        /// Draggable content
        Center(
          child: GestureDetector(
            onVerticalDragUpdate: _onVerticalDragUpdate,
            onVerticalDragEnd: _onVerticalDragEnd,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              transform: Matrix4.translationValues(0, -_dragOffset, 0),
              curve: Curves.easeOut,
              child: widget.child,
            ),
          ),
        ),
      ],
    );
  }
}
