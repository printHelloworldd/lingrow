// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import 'package:lingrow/config/theme/extension/app_colors.dart';
import 'package:lingrow/config/theme/extension/app_theme_extension.dart';
import 'package:lingrow/config/theme/theme_getter.dart';

class BottomNavBar extends StatelessWidget {
  final Widget child;

  const BottomNavBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = context.theme.appColors;

    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: GNav(
          onTabChange: (index) {
            switch (index) {
              case 0:
                context.go('/home');
                break;
              case 1:
                context.go('/library');
                break;
              case 2:
                // context.go('/ai');
                context.go('/textgenerator');
                break;
              case 3:
                context.go('/profile');
                break;
            }
          },
          rippleColor: appColors
              .surfaceHighlight, // tab button ripple color when pressed
          hoverColor: appColors.surface, // tab button hover color
          haptic: true, // haptic feedback
          tabBorderRadius: 8,
          tabActiveBorder: Border.all(
            color: appColors.primary,
            width: 1,
          ), // tab button border
          tabBorder: Border.all(
            color: appColors.surface,
            width: 1,
          ), // tab button border
          curve: Curves.bounceIn, // tab animation curves
          duration: Duration(milliseconds: 300), // tab animation duration
          gap: 8, // the tab button gap between icon and text
          color: appColors.surface, // unselected icon color
          activeColor: appColors.text, // selected icon and text color
          iconSize: 24, // tab button icon size
          tabBackgroundColor: appColors.primary.withOpacity(
            0.1,
          ), // selected tab background color
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 5,
          ), // navigation bar padding
          tabs: [
            GButton(
              leading: SvgPicture.asset(
                "assets/icons/pixelart/svg/home.svg",
                height: 24,
                width: 24,
                color: appColors.text,
              ),
              icon: Icons.circle, // Plug
              text: 'Home',
              textStyle: TextStyle(color: appColors.primary),
            ),
            GButton(
              leading: SvgPicture.asset(
                "assets/icons/pixelart/svg/book.svg",
                height: 24,
                width: 24,
                color: appColors.text,
              ),
              icon: Icons.circle, // Plug
              text: 'Database',
              textStyle: TextStyle(color: appColors.primary),
            ),
            GButton(
              leading: SvgPicture.asset(
                "assets/icons/pixelart/svg/zap.svg",
                height: 24,
                width: 24,
                color: appColors.text,
              ),
              icon: Icons.circle, // Plug
              text: 'AI',
              textStyle: TextStyle(color: appColors.primary),
            ),
            GButton(
              leading: SvgPicture.asset(
                "assets/icons/pixelart/svg/user.svg",
                height: 24,
                width: 24,
                color: appColors.text,
              ),
              icon: Icons.circle, // Plug
              text: "Profile",
              textStyle: TextStyle(color: appColors.primary),
            ),
          ],
        ),
      ),
      body: child,
    );
  }
}
