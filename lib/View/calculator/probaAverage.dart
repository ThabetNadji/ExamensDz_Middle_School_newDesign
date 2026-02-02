import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class probaAverage extends StatelessWidget {
  const probaAverage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          'توقعات المعدل',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.none,
            color: isDark ? CupertinoColors.white : CupertinoColors.black,
          ),
        ),
        leading: CupertinoNavigationBarBackButton(
          color: isDark ? CupertinoColors.white : CupertinoColors.black,
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: isDark ? CupertinoColors.black : const Color(0xFFF2F2F7).withOpacity(0.8),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Icon or Premium Asset
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.rocket_fill,
                    size: 80,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'قريباً جداً',
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.none,
                    color: CupertinoColors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'هذه الميزة (حساب النقاط اللازمة للهدف) قيد التطوير حالياً وستكون متوفرة في التحديث القادم لتجربة أفضل.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'DroidArabicKufi',
                    fontSize: 16,
                    color: isDark ? Colors.white70 : Colors.black54,
                    height: 1.5,
                    decoration: TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 40),
                CupertinoButton(
                  color: const Color(0xFF167F57),
                  borderRadius: BorderRadius.circular(16),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'الرجوع',
                    style: TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
