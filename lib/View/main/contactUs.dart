import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'package:myEduApp/View/main/theme.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// A modern contact page following Material 3 design principles
/// 
/// Displays contact information, social links, and app download options
/// with smooth animations and professional styling.
class ContactUsPage extends StatefulWidget {
  const ContactUsPage({Key? key}) : super(key: key);

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(
          url,
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          _showErrorSnackBar('لا يمكن فتح الرابط');
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('حدث خطأ أثناء فتح الرابط');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontFamily: 'DroidArabicKufi'),
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: CupertinoPageScaffold(
            backgroundColor: AppColors.mainBackground, // Ultra dark
          navigationBar: CupertinoNavigationBar(
            backgroundColor: AppColors.navBarBackground,
            border: null,
            middle: const Text(
              'تواصل معنا',
              style: TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      
                      // Contact Section
                      _buildSectionTitle(
                        'طرق التواصل',
                        Icons.contact_support_rounded,
                        colorScheme,
                      ),
                      const SizedBox(height: 16),
                      
                      _buildContactCards(colorScheme, textTheme),
                      const SizedBox(height: 32),

                      // Links Section
                      _buildSectionTitle(
                        'روابط مهمة',
                        Icons.link_rounded,
                        colorScheme,
                      ),
                      const SizedBox(height: 16),
                      
                      _buildLinkCard(
                        title: 'سياسة الخصوصية',
                        icon: Icons.privacy_tip_rounded,
                        onTap: () => _launchUrl(
                          'https://examensdz.blogspot.com/2021/05/privacy-policy-nadji-thabet-built.html',
                        ),
                        colorScheme: colorScheme,
                      ),
                      const SizedBox(height: 22),
                      
                      // External Links Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildExternalCard(
                                'قيمنا على المتجر',
                                'assets/images/rating.png',
                                'https://play.google.com/store/apps/details?id=com.Moyenne.ExamensDZ',
                                Colors.orange,
                                imageHeight: 85, // Adjusting height for this specific badge
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildExternalCard(
                                'تطبيقاتنا الأخرى',
                                'assets/images/google-play-badge.png',
                                'https://play.google.com/store/apps/dev?id=5349427085100767597',
                                Colors.blue,
                                imageHeight: 85, // Adjusting height for this specific badge
                                
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Footer
                      _buildFooter(colorScheme),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildSectionTitle(
    String title,
    IconData icon,
    ColorScheme colorScheme,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          icon,
          size: 24,
          color: colorScheme.primary,
        ),
      ],
    );
  }

  Widget _buildContactCards(ColorScheme colorScheme, TextTheme textTheme) {
    return Column(
      children: [
        _buildContactCard(
          title: 'فيسبوك',
          subtitle: 'تابعنا على فيسبوك',
          icon: Icons.facebook_rounded,
          imagePath: '', // Use icon instead of missing image
          onTap: () => _launchUrl(
            'https://www.facebook.com/profile.php?id=100067791386888',
          ),
          colorScheme: colorScheme,
          backgroundColor: const Color(0xFF1877F2), // Facebook Blue
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          title: 'البريد الإلكتروني',
          subtitle: 'myeducappse@gmail.com',
          icon: Icons.alternate_email_rounded,
          imagePath: '', // Using stylized icon
          onTap: null,
          colorScheme: colorScheme,
          isEmail: true,
          gradient: LinearGradient(
            colors: [
              const Color(0xFFEA4335), // Gmail Red
              const Color(0xFFFBBC05), // Google Yellow
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String imagePath,
    required VoidCallback? onTap,
    required ColorScheme colorScheme,
    bool isEmail = false,
    Color? backgroundColor,
    Gradient? gradient,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.outlineVariant.withOpacity(0.5),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              if (onTap != null)
                Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 16,
                  color: colorScheme.primary,
                ),
              const Spacer(),
              Expanded(
                flex: 8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 4),
                    SelectableText(
                      subtitle,
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: backgroundColor ?? (gradient == null ? colorScheme.primaryContainer : null),
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(14),
                  image: imagePath.isNotEmpty 
                    ? DecorationImage(
                        image: AssetImage(imagePath),
                        fit: BoxFit.cover,
                      )
                    : null,
                ),
                child: imagePath.isEmpty 
                  ? Icon(icon, color: Colors.white, size: 28)
                  : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLinkCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required ColorScheme colorScheme,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: colorScheme.outlineVariant.withOpacity(0.5),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.arrow_back_ios_rounded,
                size: 16,
                color: colorScheme.primary,
              ),
              const Spacer(),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'DroidArabicKufi',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(width: 12),
              Icon(
                icon,
                size: 22,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDownloadCard({
    required String title,
    required IconData icon,
    required String url,
    required ColorScheme colorScheme,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _launchUrl(url),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primaryContainer,
                colorScheme.primaryContainer.withOpacity(0.7),
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.primary.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.download_rounded,
                  color: colorScheme.onPrimary,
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
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onPrimaryContainer,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'تحميل من متجر بلاي',
                      style: TextStyle(
                        fontFamily: 'DroidArabicKufi',
                        fontSize: 12,
                        color: colorScheme.onPrimaryContainer.withOpacity(0.7),
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                icon,
                size: 28,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(ColorScheme colorScheme) {
    final currentYear = DateTime.now().year.toString();
    
    return Column(
      children: [
        Divider(
          color: colorScheme.outlineVariant.withOpacity(0.5),
          thickness: 1,
        ),
        const SizedBox(height: 16),
        Text(
          'ExamensDZ © $currentYear',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'جميع الحقوق محفوظة',
          style: TextStyle(
            fontFamily: 'DroidArabicKufi',
            fontSize: 12,
            color: colorScheme.onSurfaceVariant.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildExternalCard(
      String title, String imagePath, String url, Color accentColor, {double imageHeight = 40}) {
    return InkWell(
      onTap: () => _launchUrl(url),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: accentColor.withOpacity(0.1), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(imagePath, height: imageHeight),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'DroidArabicKufi',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}