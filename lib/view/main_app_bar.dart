import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';

import '../theme/app_colors.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<SliderDrawerState>? sliderDrawerKey;
  final VoidCallback? onHomePressed;
  final VoidCallback? onLogoutPressed;

  const MainAppBar({
    Key? key,
    required this.sliderDrawerKey,
    this.onHomePressed,
    this.onLogoutPressed,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _openDrawer(GlobalKey<SliderDrawerState>? key) {
    key?.currentState?.toggle();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        "DartSound",
        style: TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: 20,
          letterSpacing: 2.0,
          color: AppColors.textPrimary,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: CupertinoButton(
        padding: EdgeInsets.zero,
        minSize: 0,
        onPressed: () => _openDrawer(sliderDrawerKey),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: const Icon(
            CupertinoIcons.bars,
            color: AppColors.textSecondary,
            size: 24,
          ),
        ),
      ),
      actions: [
        CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: onHomePressed ?? () {},
          child: Container(
            padding: const EdgeInsets.all(8),
            child: const Icon(
              CupertinoIcons.house,
              color: AppColors.textSecondary,
              size: 22,
            ),
          ),
        ),
        const SizedBox(width: 4),
        CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () => _openDrawer(sliderDrawerKey),
          child: Container(
            padding: const EdgeInsets.all(8),
            child: const Icon(
              CupertinoIcons.settings,
              color: AppColors.textSecondary,
              size: 22,
            ),
          ),
        ),
        const SizedBox(width: 4),
        CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: onLogoutPressed ?? () {},
          child: Container(
            padding: const EdgeInsets.all(8),
            child: const Icon(
              CupertinoIcons.power,
              color: AppColors.textSecondary,
              size: 22,
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}
