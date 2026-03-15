import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../database/database_helper.dart';
import '../generated/Assets.dart';
import '../theme/app_colors.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _animationController.forward();
    _navigateToHome();
  }

  void _navigateToHome() async {
    final Future<void> dbInitialization = DatabaseHelper.instance.insertInitialAudioItems();
    final Future<void> minDisplayTime = Future.delayed(const Duration(milliseconds: 2500));

    try {
      await Future.wait([dbInitialization, minDisplayTime]);

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Home(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar la base de datos: $e')),
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Home(),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final imageSize = constraints.maxHeight > 600
                  ? 320.0
                  : (constraints.maxHeight * 0.35).clamp(200.0, 320.0);
              final isSmallScreen = constraints.maxHeight < 500;

              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: imageSize,
                              maxHeight: imageSize,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: AppColors.elegantShadow,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: Image.asset(
                                Assets.assetsSplash,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: imageSize,
                                    height: imageSize,
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Icon(
                                      CupertinoIcons.music_note_2,
                                      size: imageSize * 0.3,
                                      color: AppColors.textTertiary,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 32 : 56),
                          const CupertinoActivityIndicator(
                            color: AppColors.accentGold,
                            radius: 14,
                          ),
                          SizedBox(height: isSmallScreen ? 24 : 40),
                          Text(
                            'DartSound',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: isSmallScreen ? 20 : 24,
                              fontWeight: FontWeight.w300,
                              letterSpacing: 3.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Reproductor de música premium',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: isSmallScreen ? 13 : 15,
                              fontWeight: FontWeight.w300,
                              letterSpacing: 0.8,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
