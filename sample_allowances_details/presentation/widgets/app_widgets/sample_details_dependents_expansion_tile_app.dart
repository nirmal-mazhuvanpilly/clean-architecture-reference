import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sample_allowances/gen/assets.gen.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/color_palette.dart';

class SampleDetailsDependentsExpansionTileApp extends StatefulWidget {
  const SampleDetailsDependentsExpansionTileApp({
    required this.header,
    required this.expandedContent,
    super.key,
    this.initiallyExpanded = false,
    this.style = const CnDefaultExpansionTileStyle(),
  });

  final Widget header;
  final Widget expandedContent;
  final bool initiallyExpanded;
  final CnExpansionTileStyle style;

  @override
  State<SampleDetailsDependentsExpansionTileApp> createState() =>
      _SampleDetailsDependentsExpansionTileAppState();
}

class _SampleDetailsDependentsExpansionTileAppState
    extends State<SampleDetailsDependentsExpansionTileApp>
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
        return Material(
          color: ColorPalette.transparent,
          child: GestureDetector(
            onTap: _toggleExpanded,
            behavior: HitTestBehavior.translucent,
            child: CnCustomDottedBorder(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ✅ Header
                  Row(
                    children: [
                      Expanded(child: widget.header),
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
          ),
        );
      },
    );
  }
}
