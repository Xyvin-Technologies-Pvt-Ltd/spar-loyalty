import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/category.dart';

class CategoryChip extends StatefulWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  State<CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<CategoryChip> {
  bool _isPressed = false;

  // Define gradient colors for different categories
  List<Color> _getCategoryGradient() {
    final index = widget.category.id.hashCode % 6;
    switch (index) {
      case 0:
        return [const Color(0xFFFF6B35), const Color(0xFFFF8E53)];
      case 1:
        return [const Color(0xFF6C63FF), const Color(0xFF8B85FF)];
      case 2:
        return [const Color(0xFF00BFA6), const Color(0xFF26D5C0)];
      case 3:
        return [const Color(0xFFFF5252), const Color(0xFFFF7B7B)];
      case 4:
        return [const Color(0xFFFFAB00), const Color(0xFFFFBF3C)];
      default:
        return [const Color(0xFF00C853), const Color(0xFF26E070)];
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = _getCategoryGradient();

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Column(
          children: [
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: gradientColors[0].withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  widget.category.icon,
                  style: const TextStyle(fontSize: 36),
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms)
                .scale(delay: 100.ms, duration: 300.ms),
            const SizedBox(height: 8),
            SizedBox(
              width: 75,
              child: Text(
                widget.category.name,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
