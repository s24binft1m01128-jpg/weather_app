import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';


class ShimmerLoader extends StatelessWidget {
  final bool isDark;

  const ShimmerLoader({this.isDark = true, super.key});

  @override
  Widget build(BuildContext context) {
    final baseColor = isDark
        ? const Color(0xFF1B2B40)
        : const Color(0xFFD0E8F8);
    final highlightColor = isDark
        ? const Color(0xFF2B3B50)
        : const Color(0xFFE0F4FE);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const _ShimmerContainer(height: 160, borderRadius: 20),
              const SizedBox(height: 20),
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 64,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: baseColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _ShimmerContainer(height: 100, borderRadius: 16),
                  _ShimmerContainer(height: 100, borderRadius: 16),
                  _ShimmerContainer(height: 100, borderRadius: 16),
                  _ShimmerContainer(height: 100, borderRadius: 16),
                ],
              ),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    height: 60,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShimmerContainer extends StatelessWidget {
  final double height;
  final double borderRadius;

  const _ShimmerContainer({required this.height, required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}
