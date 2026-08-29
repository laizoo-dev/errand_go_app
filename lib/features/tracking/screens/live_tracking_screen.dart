import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String orderId;
  final String errandType;

  const LiveTrackingScreen({
    super.key,
    this.orderId = '#ERR-8492',
    this.errandType = 'Buy & Deliver Errand',
  });

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _driverMoveController;
  int _currentStatusIndex = 1;
  Timer? _statusTimer;

  final List<Map<String, dynamic>> _statusSteps = [
    {'title': 'Order Placed', 'subtitle': 'We received your request', 'time': '12:40 PM', 'completed': true},
    {'title': 'Driver Assigned', 'subtitle': 'Alex M. accepted your errand', 'time': '12:42 PM', 'completed': true},
    {'title': 'Purchasing / Pickup', 'subtitle': 'Driver is getting your items', 'time': 'In progress', 'completed': false},
    {'title': 'On the Way', 'subtitle': 'Heading directly to your location', 'time': 'Pending', 'completed': false},
    {'title': 'Delivered', 'subtitle': 'Order completed successfully', 'time': 'Pending', 'completed': false},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _driverMoveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    _statusTimer = Timer.periodic(const Duration(seconds: 7), (timer) {
      if (_currentStatusIndex < _statusSteps.length - 1) {
        _nextStep();
      }
    });
  }

  void _nextStep() {
    if (_currentStatusIndex < _statusSteps.length - 1) {
      setState(() {
        _currentStatusIndex++;
        _statusSteps[_currentStatusIndex]['completed'] = true;
        _statusSteps[_currentStatusIndex]['time'] = 'Just now';
      });
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _driverMoveController.dispose();
    _statusTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Stack(
        children: [
          _buildInteractiveMap(),
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: AppColors.textPrimary),
                  ),
                ),
                GestureDetector(
                  onTap: _nextStep,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${widget.orderId} • LIVE',
                          style: AppStyles.bodySmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.22,
            maxChildSize: 0.88,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 25,
                      offset: const Offset(0, -10),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  children: [
                    Center(
                      child: Container(
                        width: 44,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ESTIMATED DELIVERY',
                              style: AppStyles.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _currentStatusIndex == 4 ? 'Arrived!' : '10 - 15 Mins',
                              style: AppStyles.headingLarge.copyWith(
                                fontSize: 26,
                                color: _currentStatusIndex == 4 ? AppColors.success : AppColors.accent,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            _statusSteps[_currentStatusIndex]['title'],
                            style: AppStyles.bodySmall.copyWith(
                              color: AppColors.accent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Divider(color: AppColors.border),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.inputBackground,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: AppColors.accent.withOpacity(0.2),
                                child: const Icon(Icons.person_rounded, color: AppColors.accent, size: 32),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: const BoxDecoration(
                                    color: AppColors.success,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.check, color: Colors.white, size: 10),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Alex Morgan', style: AppStyles.headingSmall.copyWith(fontSize: 16)),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                    const SizedBox(width: 4),
                                    Text('4.9 (240+ errands)', style: AppStyles.bodySmall),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          _buildActionButton(Icons.phone_rounded, AppColors.success),
                          const SizedBox(width: 8),
                          _buildActionButton(Icons.chat_bubble_rounded, AppColors.accent),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'DELIVERY TIMELINE',
                      style: AppStyles.bodySmall.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(_statusSteps.length, (index) {
                      final step = _statusSteps[index];
                      final isCurrent = index == _currentStatusIndex;
                      final isDone = index <= _currentStatusIndex;

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isDone ? AppColors.accent : AppColors.surface,
                                  border: Border.all(
                                    color: isDone ? AppColors.accent : AppColors.border,
                                    width: 2,
                                  ),
                                ),
                                child: isDone
                                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                                    : null,
                              ),
                              if (index != _statusSteps.length - 1)
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  width: 2,
                                  height: 42,
                                  color: index < _currentStatusIndex ? AppColors.accent : AppColors.border,
                                ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      step['title'],
                                      style: AppStyles.bodyMedium.copyWith(
                                        fontWeight: isCurrent ? FontWeight.bold : FontWeight.w600,
                                        color: isDone ? AppColors.textPrimary : AppColors.textSecondary,
                                      ),
                                    ),
                                    Text(
                                      step['time'],
                                      style: AppStyles.bodySmall.copyWith(fontSize: 11),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  step['subtitle'],
                                  style: AppStyles.bodySmall.copyWith(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildInteractiveMap() {
    return AnimatedBuilder(
      animation: _driverMoveController,
      builder: (context, child) {
        final progress = _driverMoveController.value;
        final size = MediaQuery.of(context).size;

        final path = Path()
          ..moveTo(0, size.height * 0.25)
          ..cubicTo(
            size.width * 0.3,
            size.height * 0.2,
            size.width * 0.7,
            size.height * 0.5,
            size.width,
            size.height * 0.35,
          );

        final metrics = path.computeMetrics().first;
        final tangent = metrics.getTangentForOffset(metrics.length * progress);
        final driverOffset = tangent?.position ?? Offset.zero;

        final destinationOffset = Offset(size.width * 0.78, size.height * 0.38);

        return Stack(
          children: [
            Container(
              color: const Color(0xFF0F172A),
              child: CustomPaint(
                painter: _DarkMapPainter(
                  roadPath: path,
                  driverPosition: driverOffset,
                  destinationPosition: destinationOffset,
                ),
                size: Size.infinite,
              ),
            ),
            Positioned(
              left: destinationOffset.dx - 45,
              top: destinationOffset.dy - 60,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withOpacity(0.4),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Text(
                      'Your Location',
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Icon(Icons.location_on_rounded, color: AppColors.accent, size: 36),
                ],
              ),
            ),
            Positioned(
              left: driverOffset.dx - 24,
              top: driverOffset.dy - 24,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.1).animate(
                  CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.6),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.two_wheeler_rounded, color: Colors.white, size: 22),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DarkMapPainter extends CustomPainter {
  final Path roadPath;
  final Offset driverPosition;
  final Offset destinationPosition;

  _DarkMapPainter({
    required this.roadPath,
    required this.driverPosition,
    required this.destinationPosition,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintRoad = Paint()
      ..color = const Color(0xFF1E293B)
      ..strokeWidth = 32
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paintGlowRoute = Paint()
      ..color = AppColors.accent.withOpacity(0.3)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paintRoute = Paint()
      ..color = AppColors.accent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(roadPath, paintRoad);

    final routePath = Path()
      ..moveTo(driverPosition.dx, driverPosition.dy)
      ..lineTo(destinationPosition.dx, destinationPosition.dy);

    canvas.drawPath(routePath, paintGlowRoute);
    canvas.drawPath(routePath, paintRoute);
  }

  @override
  bool shouldRepaint(covariant _DarkMapPainter oldDelegate) => true;
}