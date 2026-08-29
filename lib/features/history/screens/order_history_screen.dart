import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  final List<Map<String, dynamic>> _orders = const [
    {
      'id': '1033',
      'date': 'Today, 02:15 PM',
      'itemsCount': 3,
      'price': '\$42.50',
      'status': 'In Progress',
      'icon': Icons.local_shipping_rounded,
      'address': '742 Evergreen Terrace, Springfield',
      'payment': 'Credit Card (**** 4242)',
      'items': [
        {'name': 'Express Parcel Delivery', 'qty': 1, 'price': '\$25.00'},
        {'name': 'Priority Handling', 'qty': 1, 'price': '\$10.00'},
        {'name': 'Insurance Service', 'qty': 1, 'price': '\$7.50'},
      ],
    },
    {
      'id': '1032',
      'date': 'Yesterday, 08:30 PM',
      'itemsCount': 1,
      'price': '\$15.00',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '100 Sunset Blvd, Los Angeles',
      'payment': 'Apple Pay',
      'items': [
        {'name': 'Standard Parcel', 'qty': 1, 'price': '\$15.00'},
      ],
    },
    {
      'id': '1031',
      'date': '24 Aug 2026, 01:10 PM',
      'itemsCount': 5,
      'price': '\$89.99',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '12 Wall Street, New York',
      'payment': 'Cash on Delivery',
      'items': [
        {'name': 'Document Box', 'qty': 2, 'price': '\$40.00'},
        {'name': 'Fragile Shipping', 'qty': 3, 'price': '\$49.99'},
      ],
    },
    {
      'id': '1030',
      'date': '22 Aug 2026, 07:45 PM',
      'itemsCount': 2,
      'price': '\$27.30',
      'status': 'Cancelled',
      'icon': Icons.cancel_rounded,
      'address': '55 Market St, San Francisco',
      'payment': 'Credit Card (**** 8811)',
      'items': [
        {'name': 'Small Package', 'qty': 2, 'price': '\$27.30'},
      ],
    },
    {
      'id': '1029',
      'date': '19 Aug 2026, 11:20 AM',
      'itemsCount': 4,
      'price': '\$63.00',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '88 Ocean Drive, Miami',
      'payment': 'Apple Pay',
      'items': [
        {'name': 'Medium Box', 'qty': 4, 'price': '\$63.00'},
      ],
    },
    {
      'id': '1028',
      'date': '15 Aug 2026, 09:05 PM',
      'itemsCount': 2,
      'price': '\$31.50',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '45 Michigan Ave, Chicago',
      'payment': 'Credit Card (**** 1234)',
      'items': [
        {'name': 'Fast Delivery', 'qty': 2, 'price': '\$31.50'},
      ],
    },
    {
      'id': '1027',
      'date': '10 Aug 2026, 03:40 PM',
      'itemsCount': 6,
      'price': '\$112.10',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '123 Main St, Seattle',
      'payment': 'Cash on Delivery',
      'items': [
        {'name': 'Heavy Goods', 'qty': 6, 'price': '\$112.10'},
      ],
    },
    {
      'id': '1026',
      'date': '05 Aug 2026, 06:15 PM',
      'itemsCount': 1,
      'price': '\$18.50',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '99 Broadway, Austin',
      'payment': 'Apple Pay',
      'items': [
        {'name': 'Standard Envelope', 'qty': 1, 'price': '\$18.50'},
      ],
    },
    {
      'id': '1025',
      'date': '01 Aug 2026, 12:00 PM',
      'itemsCount': 3,
      'price': '\$45.00',
      'status': 'Cancelled',
      'icon': Icons.cancel_rounded,
      'address': '77 Pine St, Boston',
      'payment': 'Credit Card (**** 9900)',
      'items': [
        {'name': 'Gift Box Package', 'qty': 3, 'price': '\$45.00'},
      ],
    },
    {
      'id': '1024',
      'date': '28 Jul 2026, 08:50 AM',
      'itemsCount': 2,
      'price': '\$29.90',
      'status': 'Delivered',
      'icon': Icons.check_circle_rounded,
      'address': '202 Birch Rd, Denver',
      'payment': 'Cash on Delivery',
      'items': [
        {'name': 'Document Bag', 'qty': 2, 'price': '\$29.90'},
      ],
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.orange;
      case 'Delivered':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return AppColors.accent;
    }
  }

  void _showOrderDetails(BuildContext context, Map<String, dynamic> order) {
    final statusColor = _getStatusColor(order['status']);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order #${order['id']}',
                        style: AppStyles.headingSmall.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order['date'],
                        style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      order['status'],
                      style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(color: Color(0xFFF1F5F9)),
              const SizedBox(height: 12),
              
              const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF64748B))),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.location_on_rounded, color: AppColors.accent, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      order['address'],
                      style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              const Text('Order Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF64748B))),
              const SizedBox(height: 8),
              ...List.generate((order['items'] as List).length, (index) {
                final item = order['items'][index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${item['qty']}x ${item['name']}', style: const TextStyle(fontSize: 14, color: AppColors.textPrimary)),
                      Text(item['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 16),
              const Divider(color: Color(0xFFF1F5F9)),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Payment Method', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                  Text(order['payment'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(
                    order['price'],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.accent),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Close', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded, color: AppColors.textPrimary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          final statusColor = _getStatusColor(order['status']);

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _showOrderDetails(context, order),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.receipt_long_rounded,
                            color: AppColors.accent,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Order #${order['id']}',
                                style: AppStyles.headingSmall.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                order['date'],
                                style: const TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                order['icon'] as IconData,
                                size: 14,
                                color: statusColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                order['status'],
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${order['itemsCount']} Items',
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              order['price'],
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: Color(0xFF94A3B8),
                            ),
                          ],
                        ),
                      ],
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