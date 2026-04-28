import 'package:flutter/material.dart';

class SavedCitiesSection extends StatelessWidget {
  final List<String> savedCities;
  final ValueChanged<String> onCityTap;
  final ValueChanged<String> onDelete;

  const SavedCitiesSection({
    super.key,
    required this.savedCities,
    required this.onCityTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (savedCities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Saved Cities',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 50,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: savedCities.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final city = savedCities[index];

              return InputChip(
                label: Text(city),
                onPressed: () => onCityTap(city),
                onDeleted: () => onDelete(city),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
