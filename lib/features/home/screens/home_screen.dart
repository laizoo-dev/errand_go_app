import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../widgets/home_header.dart';
import '../widgets/home_bottom_bar.dart';
import '../widgets/location_picker_modal.dart';
import '../widgets/notifications_modal.dart';
import '../../tracking/widgets/mock_map_view.dart';
import '../../history/screens/order_history_screen.dart';
import '../../errands/screens/buy_errand_screen.dart';
import '../../errands/screens/send_parcel_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
  String _selectedLocation = 'lichana, Biskra, Algeria';
  final PageController _promoController = PageController();
  int _currentPromoIndex = 0;

  final List<Map<String, dynamic>> _promos = [
    {
      'title': 'Fast Grocery Pickup',
      'subtitle': 'Driver buys & delivers within 30 mins',
      'tag': 'POPULAR',
      'color': AppColors.accent,
      'icon': Icons.shopping_basket_rounded,
    },
    {
      'title': 'Send Express Parcels',
      'subtitle': 'Safe & tracked local courier delivery',
      'tag': 'INSTANT',
      'color': AppColors.primary,
      'icon': Icons.local_post_office_rounded,
    },
  ];

  final List<Map<String, dynamic>> _quickErrands = [
  {
    'title': 'Pharmacy',
    'icon': Icons.medical_services_outlined,
    'color': const Color(0xFF10B981),
    'category': 'Pharmacy Errand',
    'hint': 'e.g., Painkillers, Vitamins, Prescription items...',
  },
  {
    'title': 'Supermarket',
    'icon': Icons.storefront_outlined,
    'color': const Color(0xFF3B82F6),
    'category': 'Supermarket Shopping',
    'hint': 'e.g., Milk, Bread, Eggs, Snacks...',
  },
  {
    'title': 'Documents',
    'icon': Icons.description_outlined,
    'color': const Color(0xFF8B5CF6),
    'category': 'Document Transfer',
    'hint': 'e.g., Signed contracts, Papers pickup...',
  },
  {
    'title': 'Keys & Items',
    'icon': Icons.vpn_key_outlined,
    'color': const Color(0xFFF59E0B),
    'category': 'Keys & Personal Items',
    'hint': 'e.g., Home keys left at office, Forgotten charger...',
  },
];

  void _openLocationPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LocationPickerModal(
        onLocationSelected: (location) {
          setState(() {
            _selectedLocation = location;
          });
        },
      ),
    );
  }

  void _openNotifications() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const NotificationsModal(),
    );
  }

  Widget _buildHomeBody() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      children: [
        SizedBox(
          height: 150,
          child: PageView.builder(
            controller: _promoController,
            itemCount: _promos.length,
            onPageChanged: (index) {
              setState(() {
                _currentPromoIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final promo = _promos[index];
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: promo['color'],
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: (promo['color'] as Color).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              promo['tag'],
                              style: AppStyles.bodySmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            promo['title'],
                            style: AppStyles.headingMedium.copyWith(color: Colors.white, fontSize: 18),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            promo['subtitle'],
                            style: AppStyles.bodySmall.copyWith(color: Colors.white.withOpacity(0.85), fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      promo['icon'],
                      size: 60,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _promos.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: _currentPromoIndex == index ? 20 : 6,
              decoration: BoxDecoration(
                color: _currentPromoIndex == index ? AppColors.accent : AppColors.border,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'WHAT DO YOU NEED?',
          style: AppStyles.bodySmall.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BuyErrandScreen()),
                  );
                },
                child: Container(
                  height: 160,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shopping_bag_rounded, color: AppColors.accent, size: 28),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text('Buy for Me', style: AppStyles.headingSmall.copyWith(fontSize: 16)),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.accent),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text('Personal Shopper', style: AppStyles.bodySmall.copyWith(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SendParcelScreen()),
                  );
                },
                child: Container(
                  height: 160,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.local_shipping_rounded, color: AppColors.primary, size: 28),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text('Send Parcel', style: AppStyles.headingSmall.copyWith(fontSize: 16)),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.primary),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text('Instant Courier', style: AppStyles.bodySmall.copyWith(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(
          'QUICK CATEGORIES',
          style: AppStyles.bodySmall.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.85,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: _quickErrands.length,
          itemBuilder: (context, index) {
            final item = _quickErrands[index];
            return InkWell(
              onTap: () {
                if (item['title'] == 'Documents' || item['title'] == 'Keys & Items') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SendParcelScreen(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BuyErrandScreen(
                        initialCategory: item['category'],
                        initialHint: item['hint'],
                      ),
                    ),
                  );
                }
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (item['color'] as Color).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(item['icon'], color: item['color'], size: 22),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title'],
                      style: AppStyles.bodySmall.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              const Icon(Icons.shield_outlined, color: AppColors.accent, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Direct Cash & Live Tracking', style: AppStyles.headingSmall.copyWith(fontSize: 13)),
                    const SizedBox(height: 2),
                    Text('Pay your driver upon delivery. No credit card required.', style: AppStyles.bodySmall.copyWith(fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHomeBody(),
      const MockMapView(),
      const OrderHistoryScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            if (_currentNavIndex == 0)
              HomeHeader(
                currentLocation: _selectedLocation,
                onLocationTap: _openLocationPicker,
                onNotificationTap: _openNotifications,
              ),
            Expanded(child: pages[_currentNavIndex]),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
      ),
    );
  }
}