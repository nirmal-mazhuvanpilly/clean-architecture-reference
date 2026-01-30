import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sample_allowances/gen/assets.gen.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/themes/color_palette.dart';

class SampleUpdateRequestCustomExpansionTile extends StatefulWidget {
  const SampleUpdateRequestCustomExpansionTile({
    required this.title,
    required this.expandedContent,
    super.key,
    this.initiallyExpanded = false,
    this.style = const CnDefaultExpansionTileStyle(),
    this.customIconWidget,
  });

  final String title;
  final Widget expandedContent;
  final bool initiallyExpanded;
  final CnExpansionTileStyle style;
  final Widget? customIconWidget;

  @override
  State<SampleUpdateRequestCustomExpansionTile> createState() =>
      _SampleUpdateRequestCustomExpansionTileState();
}

class _SampleUpdateRequestCustomExpansionTileState
    extends State<SampleUpdateRequestCustomExpansionTile>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<bool> _isExpandedNotifier = ValueNotifier(false);
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _isExpandedNotifier.value = widget.initiallyExpanded;

    _animationController = AnimationController(
      duration: widget.style.animationDuration,
      vsync: this,
      value: widget.initiallyExpanded ? 1.0 : 0.0,
    );
  }

  @override
  void dispose() {
    _isExpandedNotifier.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    final expanded = !_isExpandedNotifier.value;
    _isExpandedNotifier.value = expanded;

    if (expanded) {
      unawaited(_animationController.forward());
    } else {
      unawaited(_animationController.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;

    return ValueListenableBuilder<bool>(
      valueListenable: _isExpandedNotifier,
      builder: (context, isExpanded, _) {
        return Container(
          decoration: BoxDecoration(
            color: style.backgroundColor,
            border: Border.all(color: style.borderColor),
            borderRadius: style.borderRadius,
          ),
          child: Material(
            color: ColorPalette.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ✅ Header
                GestureDetector(
                  onTap: _toggleExpanded,
                  behavior: HitTestBehavior.translucent,
                  child: AnimatedPadding(
                    duration: style.animationDuration,
                    padding: style.headerPadding,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: style.titleTextStyle,
                          ),
                        ),
                        widget.customIconWidget ??
                            Container(
                              alignment: Alignment.center,
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: style.arrowBackgroundColor,
                              ),
                              child: AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0.0,
                                duration: style.animationDuration,
                                child: SvgPicture.asset(Assets.svg.arrowDown),
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
                // ✅ Expanded Content
                AnimatedSize(
                  duration: style.animationDuration,
                  curve: style.animationCurve,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? Container(
                          width: double.infinity,
                          padding: style.expandedContentPadding,
                          child: widget.expandedContent,
                        )
                      : const SizedBox(width: double.maxFinite),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
