import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';
import '../utils/grade_calculator.dart';
import '../widgets/grade_legend.dart';

class ResultsScreen extends StatefulWidget {
  final GWAResult result;
  final String mode;
  final VoidCallback onBack;

  const ResultsScreen({
    super.key,
    required this.result,
    required this.mode,
    required this.onBack,
  });

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 16,
              left: 16,
              right: 16,
            ),
            child: Row(
              children: [
                Material(
                  color: const Color(0xFFF3F4F6), // gray-100
                  borderRadius: BorderRadius.circular(22), // rounded-full
                  child: InkWell(
                    onTap: widget.onBack,
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.arrowLeft,
                        size: 22,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Your Results',
                  style: AppTheme.pacifico.copyWith(
                    fontSize: 30, // text-3xl
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // GWA Card
                  SlideTransition(
                    position: _slideUp,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(24), // rounded-3xl
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  LucideIcons.award,
                                  size: 24,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Your General Weighted Average',
                                      style: AppTheme.poppins.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '${widget.result.totalUnits} total units',
                                      style: AppTheme.poppins.copyWith(
                                        color: Colors.white.withOpacity(0.7),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Text(
                            widget.result.gwa.toStringAsFixed(2),
                            style: AppTheme.poppins.copyWith(
                              fontSize: 72, // text-7xl
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            getGradeDescription(widget.result.gwa),
                            style: AppTheme.poppins.copyWith(
                              fontSize: 20, // text-xl
                              fontWeight: FontWeight.w600,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Subject Breakdown
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.bookOpen,
                        size: 20,
                        color: Colors.black,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Subject Breakdown',
                        style: AppTheme.poppins.copyWith(
                          fontSize: 18, // text-lg
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  ...widget.result.results.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return _buildBreakdownItem(item, index);
                  }),

                  const SizedBox(height: 24),
                  const GradeLegend(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(GradeResult item, int index) {
    // Simple delay animation
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB), // gray-50
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(16), // rounded-2xl
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.subject.name,
                        style: AppTheme.poppins.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        '${item.subject.units} ${item.subject.units == 1 ? 'unit' : 'units'}',
                        style: AppTheme.poppins.copyWith(
                          fontSize: 14,
                          color: const Color(0xFF4B5563), // gray-600
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item.equivalentGrade.toStringAsFixed(2),
                      style: AppTheme.poppins.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    if (widget.mode == 'percentage')
                      Text(
                        '${item.subject.grade}%',
                        style: AppTheme.poppins.copyWith(
                          fontSize: 14,
                          color: const Color(0xFF6B7280), // gray-500
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.only(top: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Weighted Points:',
                    style: AppTheme.poppins.copyWith(
                      color: const Color(0xFF4B5563), // gray-600
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    item.weightedPoints.toStringAsFixed(2),
                    style: AppTheme.poppins.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
