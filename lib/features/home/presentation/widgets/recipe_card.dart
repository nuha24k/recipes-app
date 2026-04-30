import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String title;
  final String metadata;
  final String imageUrl;
  final bool imageOnRight;
  final bool isRecipeOfTheWeek;

  const RecipeCard({
    super.key,
    required this.title,
    required this.metadata,
    required this.imageUrl,
    this.imageOnRight = true,
    this.isRecipeOfTheWeek = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      margin: const EdgeInsets.only(bottom: 24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Card
          Container(
            width: double.infinity,
            height: 160,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6), // Off-white/light gray
              borderRadius: BorderRadius.circular(32),
            ),
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                if (!imageOnRight) const Spacer(flex: 2), // Push text to right if image on left
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Text(
                        metadata,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                if (imageOnRight) const Spacer(flex: 2), // Push text to left if image on right
              ],
            ),
          ),

          // Food Image
          Positioned(
            right: imageOnRight ? -20 : null,
            left: !imageOnRight ? -20 : null,
            top: -10,
            bottom: -10,
            width: 140,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.fastfood, color: Colors.white, size: 48),
                  ),
                ),
              ),
            ),
          ),

          // Recipe of the Week Badge
          if (isRecipeOfTheWeek)
            Positioned(
              bottom: -12,
              left: 40, // Centered or slightly offset
              child: Transform.rotate(
                angle: -0.05, // Slight rotation for a dynamic feel
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    "RECIPE OF THE WEEK!",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
