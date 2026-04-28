import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        Text(
          'Saved Cities',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 50.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: savedCities.length,
            separatorBuilder: (_, index) => SizedBox(width: 8.w),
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
        SizedBox(height: 20.h),
      ],
    );
  }
}
