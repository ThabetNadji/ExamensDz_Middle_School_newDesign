import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../main/MyViewModel.dart';

class readerTheme extends StatelessWidget {
  const readerTheme({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var myViewModel = Provider.of<MyViewModel>(context, listen: false);
    bool isNightMode = myViewModel.getThemeView();

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption(
              context,
              title: "الوضع المضيئ",
              subtitle: "مناسب للقراءة في النهار",
              icon: Icons.wb_sunny_rounded,
              isSelected: !isNightMode,
              onTap: () {
                setState(() => isNightMode = false);
                myViewModel.setThemView(false);
              },
            ),
            const SizedBox(height: 12),
            _buildThemeOption(
              context,
              title: "الوضع المظلم",
              subtitle: "مريح للعين في الإضاءة الخافتة",
              icon: Icons.nights_stay_rounded,
              isSelected: isNightMode,
              onTap: () {
                setState(() => isNightMode = true);
                myViewModel.setThemView(true);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF167F57).withOpacity(0.1) 
              : Colors.grey.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF167F57) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF167F57).withOpacity(0.2) : Colors.grey.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? const Color(0xFF167F57) : Colors.grey,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: 'DroidArabicKufi',
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: isSelected ? const Color(0xFF167F57) : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
