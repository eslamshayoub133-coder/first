import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.onLogout,
    required this.onToggleTheme,
  });

  final VoidCallback onLogout;
  final VoidCallback onToggleTheme;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Weather App'),
      actions: [
        IconButton(
          onPressed: onToggleTheme,
          icon: const Icon(Icons.brightness_6),
        ),
        IconButton(onPressed: onLogout, icon: const Icon(Icons.logout)),
      ],
    );
  }
}
