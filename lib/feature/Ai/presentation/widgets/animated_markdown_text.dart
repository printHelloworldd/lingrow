import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class SelectableMarkdownWithMenu extends StatefulWidget {
  final String markdownData;
  final Function(String) onAddPressed;

  const SelectableMarkdownWithMenu({
    super.key,
    required this.markdownData,
    required this.onAddPressed,
  });

  @override
  State<SelectableMarkdownWithMenu> createState() =>
      _SelectableMarkdownWithMenuState();
}

class _SelectableMarkdownWithMenuState
    extends State<SelectableMarkdownWithMenu> {
  bool _isAnimationFinished = false;
  String _selectedText = "";

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = context.theme.textTheme;

    return Expanded(
      child: SelectionArea(
        onSelectionChanged: (value) {
          setState(() {
            _selectedText = value?.plainText.trim() ?? "";
          });
        },
        contextMenuBuilder: (context, selectableRegionState) {
          final baseButtons = selectableRegionState.contextMenuButtonItems;

          return AdaptiveTextSelectionToolbar.buttonItems(
            buttonItems: [
              ...baseButtons,
              ContextMenuButtonItem(
                label: 'Add',
                onPressed: _selectedText.isNotEmpty
                    ? () {
                        widget.onAddPressed(_selectedText);
                        ContextMenuController.removeAny();
                      }
                    : null,
              ),
            ],
            anchors: selectableRegionState.contextMenuAnchors,
          );
        },
        child: _isAnimationFinished
            ? Markdown(data: widget.markdownData)
            : AnimatedTextKit(
                onFinished: () {
                  setState(() {
                    _isAnimationFinished = true;
                  });
                },
                key: ValueKey(widget.markdownData),
                isRepeatingAnimation: false,
                repeatForever: false,
                animatedTexts: [
                  // ScrambleAnimatedText(
                  //   "Here will be displayed generated text",
                  //   textAlign: TextAlign.start,
                  //   speed: Duration(milliseconds: 100),
                  //   textStyle: context.theme.textTheme.bodyLarge,
                  // ),
                  TypewriterAnimatedText(
                    widget.markdownData,
                    textAlign: TextAlign.start,
                    speed: Duration(milliseconds: 50),
                    textStyle: textTheme.bodyLarge,
                  ),
                  // TyperAnimatedText(
                  //   "Here will be displayed generated text",
                  //   textAlign: TextAlign.start,
                  //   speed: Duration(milliseconds: 100),
                  //   textStyle: context.theme.textTheme.bodyLarge,
                  // ),
                ],
              ),
      ),
    );
  }
}
