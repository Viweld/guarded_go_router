import 'package:flutter/cupertino.dart' show CupertinoPage;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/features/home/presentation/home_screen.dart' show HomeScreen;

/// AppBar для экранов вне [HomeScreen]: всегда показывает «Назад» и
/// согласован с жестом pop (см. [CupertinoPage] в роутере).
class SubpageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SubpageAppBar({
    super.key,
    required this.title,
    this.backgroundColor,
    this.foregroundColor,
  });

  final String title;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      leading: BackButton(
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRoutes.home);
          }
        },
      ),
    );
  }
}
