import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';

class LocationPickerModal extends StatelessWidget {
  final Function(String) onLocationSelected;

  const LocationPickerModal({
    super.key,
    required this.onLocationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> mockLocations = [
      {'title': 'Home', 'subtitle': '742 Evergreen Terrace, New York'},
      {'title': 'Work', 'subtitle': '350 Fifth Avenue, 21st Floor'},
      {'title': 'Gym', 'subtitle': '128 Central Park South'},
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Select Location',
            style: AppStyles.headingMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search new address...',
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
              fillColor: AppColors.inputBackground,
              filled: true,
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.my_location_rounded, color: AppColors.accent, size: 20),
            ),
            title: Text('Use Current Location', style: AppStyles.headingSmall.copyWith(fontSize: 14)),
            subtitle: Text('Using GPS for accurate pickup', style: AppStyles.bodySmall),
            onTap: () {
              onLocationSelected('Current Location (GPS)');
              Navigator.pop(context);
            },
          ),
          const Divider(height: 24),
          ...mockLocations.map((loc) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.location_on_outlined, color: AppColors.textPrimary, size: 20),
                ),
                title: Text(loc['title']!, style: AppStyles.headingSmall.copyWith(fontSize: 14)),
                subtitle: Text(loc['subtitle']!, style: AppStyles.bodySmall),
                onTap: () {
                  onLocationSelected('${loc['title']} - ${loc['subtitle']}');
                  Navigator.pop(context);
                },
              )),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}