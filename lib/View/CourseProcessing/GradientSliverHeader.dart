import 'package:flutter/material.dart';

class GradientSliverHeader extends SliverPersistentHeaderDelegate {
  final double expandedHeight;
  final double topPadding;
  final Widget largeTitle; // fades
  final Widget smallTitle; // pinned
  final Widget actions;
  final Widget leading;
  final Widget bottom;

  GradientSliverHeader({
    required this.expandedHeight,
    required this.topPadding,
    required this.largeTitle,
    required this.smallTitle,
    required this.actions,
    required this.leading,
    required this.bottom,
  });

  static const double _toolbarHeight = kToolbarHeight;
  static const double _tabBarHeight = 56;

  @override
  double get minExtent => _toolbarHeight + _tabBarHeight + topPadding;

  @override
  double get maxExtent => expandedHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double t = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF167F57),
            Color(0xFF167F99),
          ],
        ),
      ),
      child: Column(
        children: [
          // 🔹 Toolbar (ALWAYS visible)
          SizedBox(height: topPadding),
          SizedBox(
            height: _toolbarHeight,
            child: Row(
              children: [
                leading,
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // 🔹 Large title (fades OUT)
                      Opacity(
                        opacity: (1 - t * 2).clamp(0.0, 1.0),
                        child: largeTitle,
                      ),
                      // 🔹 Small title (fades IN)
                      Opacity(
                        opacity: (t * 2 - 1).clamp(0.0, 1.0),
                        child: smallTitle,
                      ),
                    ],
                  ),
                ),
                actions,
              ],
            ),
          ),

          // 🔹 Tabs
          SizedBox(
            height: _tabBarHeight,
            child: bottom,
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant GradientSliverHeader oldDelegate) =>
      oldDelegate.expandedHeight != expandedHeight ||
      oldDelegate.topPadding != topPadding;
}
