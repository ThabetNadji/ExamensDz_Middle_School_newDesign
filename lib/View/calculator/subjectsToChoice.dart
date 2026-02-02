import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import '../../Controller/GetConroller.dart';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class subjectToChoise extends StatefulWidget {
  @override
  State<subjectToChoise> createState() => _subjectToChoiseState();
}

class _subjectToChoiseState extends State<subjectToChoise> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<GetController>(
      init: GetController(),
      builder: (gc) => ListView(
        reverse: true,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        children: <Widget>[
          _buildToggleChip(
            'نقطة الرياضة',
            gc.isCheckedSport,
            (val) => gc.setIsCheckedSport(val),
            isDark,
          ),
          _buildToggleChip(
            'اللغة الأمازيغية',
            gc.isCheckedAmazighe,
            (val) => gc.setIsCheckedAmazighe(val),
            isDark,
          ),
          _buildToggleChip(
            'التربية الفنية',
            gc.isCheckedArt,
            (val) => gc.setIsCheckedArt(val),
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildToggleChip(
  String label,
  bool isSelected,
  Function(bool) onToggle,
  bool isDark,
) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 6),
    child: GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onToggle(!isSelected);
      },
      child: AnimatedScale(
        scale: isSelected ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? CupertinoColors.systemGreen.withOpacity(isDark ? 0.35 : 0.25)
                    : (isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.white.withOpacity(0.55)),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected
                      ? CupertinoColors.systemGreen.withOpacity(0.6)
                      : (isDark
                          ? Colors.white.withOpacity(0.18)
                          : Colors.white.withOpacity(0.35)),
                  width: 0.8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? CupertinoColors.systemGreen.withOpacity(0.25)
                        : Colors.black.withOpacity(isDark ? 0.25 : 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: isSelected
                        ? const Padding(
                            key: ValueKey('check'),
                            padding: EdgeInsets.only(right: 6),
                            child: Icon(
                              CupertinoIcons.checkmark_circle_fill,
                              size: 16,
                              color: CupertinoColors.white,
                            ),
                          )
                        : const SizedBox.shrink(key: ValueKey('empty')),
                  ),
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 12.5,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      letterSpacing: 0.2,
                      color: isSelected
                          ? CupertinoColors.white
                          : (isDark
                              ? CupertinoColors.white.withOpacity(0.85)
                              : CupertinoColors.label),
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
}
