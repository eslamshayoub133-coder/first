import 'package:flutter/material.dart';
import 'package:weather_stage_2_test/features/theme/presentation/widgets/theme_picker_sheet.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Weather App'),
      actions: [
        IconButton(
          onPressed: () => showThemePickerSheet(context),
          icon: const Icon(Icons.palette_outlined),
        ),
        IconButton(onPressed: onLogout, icon: const Icon(Icons.logout)),
      ],
    );
  }
}
