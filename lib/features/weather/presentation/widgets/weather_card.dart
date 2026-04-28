import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final VoidCallback onSave;

  const WeatherCard({super.key, required this.weather, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final condition = _weatherDescription(weather.weatherCode);
    final formattedTime = _formatWeatherTime(weather.time);

    return Align(
      alignment: Alignment.topCenter,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 360.w;
          final cardWidth = availableWidth < 700 ? availableWidth : 500.w;
          final isCompact = cardWidth < 420;
          final isVeryNarrow = cardWidth < 280;
          final infoColumnCount = isVeryNarrow ? 1 : 2;
          final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: isVeryNarrow ? 20.sp : 22.sp,
            height: 1.0,
          );
          final countryStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: isVeryNarrow ? 12.sp : 13.sp,
            height: 1.0,
          );
          final tempStyle = Theme.of(context).textTheme.headlineMedium
              ?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.primary,
                fontSize: isVeryNarrow ? 26.sp : 30.sp,
                height: 0.95,
              );
          final conditionStyle = Theme.of(context).textTheme.bodyMedium
              ?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: isVeryNarrow ? 12.sp : 13.sp,
                height: 1.0,
              );

          return ConstrainedBox(
            constraints: BoxConstraints(maxWidth: cardWidth),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isVeryNarrow
                      ? 10.w
                      : isCompact
                      ? 12.w
                      : 16.w,
                  vertical: isVeryNarrow
                      ? 10.h
                      : isCompact
                      ? 12.h
                      : 14.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isVeryNarrow ? 6.w : 8.w,
                        vertical: 2.h,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            weather.cityName,
                            style: titleStyle,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            weather.countryName,
                            style: countryStyle,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6.h),
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8.w,
                            runSpacing: 4.h,
                            children: [
                              Text(
                                '${weather.temperature}°C',
                                style: tempStyle,
                                textAlign: TextAlign.center,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(999.r),
                                ),
                                child: Text(
                                  condition,
                                  style: conditionStyle?.copyWith(
                                    color: colorScheme.onPrimaryContainer,
                                    fontSize: isVeryNarrow ? 11.sp : 12.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Divider(color: colorScheme.outlineVariant),
                    SizedBox(height: 10.h),
                    GridView.count(
                      crossAxisCount: infoColumnCount,
                      crossAxisSpacing: 8.w,
                      mainAxisSpacing: 8.h,
                      childAspectRatio: isVeryNarrow
                          ? 2.35
                          : isCompact
                          ? 1.9
                          : 2.15,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _InfoTile(
                          icon: Icons.air,
                          label: 'Wind',
                          value: '${weather.windSpeed} km/h',
                        ),
                        _InfoTile(
                          icon: Icons.schedule,
                          label: 'Updated',
                          value: formattedTime,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    SizedBox(
                      height: isVeryNarrow ? 38.h : 40.h,
                      child: ElevatedButton.icon(
                        onPressed: onSave,
                        icon: Icon(Icons.bookmark_add, size: 16.sp),
                        label: Text(
                          'Save City',
                          style: TextStyle(
                            fontSize: isVeryNarrow ? 12.sp : 13.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

String _formatWeatherTime(String rawTime) {
  final parsed = DateTime.tryParse(rawTime);
  if (parsed == null) return rawTime;

  const monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  final month = monthNames[parsed.month - 1];
  final hour = parsed.hour % 12 == 0 ? 12 : parsed.hour % 12;
  final minute = parsed.minute.toString().padLeft(2, '0');
  final period = parsed.hour >= 12 ? 'PM' : 'AM';

  return '$month ${parsed.day}, ${parsed.year}, $hour:$minute $period';
}

String _weatherDescription(int code) {
  switch (code) {
    case 0:
      return 'Clear sky';
    case 1:
      return 'Mainly clear';
    case 2:
      return 'Partly cloudy';
    case 3:
      return 'Overcast';
    case 45:
    case 48:
      return 'Foggy';
    case 51:
    case 53:
    case 55:
      return 'Drizzle';
    case 56:
    case 57:
      return 'Freezing drizzle';
    case 61:
    case 63:
    case 65:
      return 'Rain';
    case 66:
    case 67:
      return 'Freezing rain';
    case 71:
    case 73:
    case 75:
      return 'Snow fall';
    case 77:
      return 'Snow grains';
    case 80:
    case 81:
    case 82:
      return 'Rain showers';
    case 85:
    case 86:
      return 'Snow showers';
    case 95:
      return 'Thunderstorm';
    case 96:
    case 99:
      return 'Thunderstorm with hail';
    default:
      return 'Unknown conditions';
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 9.h),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16.sp, color: colorScheme.primary),
          SizedBox(width: 6.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10.sp,
                    height: 1.0,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 11.sp,
                    height: 1.05,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
