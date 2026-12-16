import 'package:flutter/material.dart';

class ProductArt extends StatelessWidget {
  const ProductArt({super.key, required this.seed, required this.icon});

  final String seed;
  final IconData icon;

  static const List<List<Color>> _palettes = [
    [Color(0xFFD7F2EA), Color(0xFF8FD3BE)],
    [Color(0xFFFFE3D3), Color(0xFFF7B896)],
    [Color(0xFFE3E7FF), Color(0xFFABB6F5)],
    [Color(0xFFFFF1C9), Color(0xFFF2CF76)],
    [Color(0xFFFBDDEB), Color(0xFFEFA6C6)],
    [Color(0xFFDDF1FF), Color(0xFF93CBEF)],
  ];

  Widget _circle(double size, double alpha) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: alpha),
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var hash = 0;
    for (final unit in seed.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    final palette = _palettes[hash % _palettes.length];
    final accent =
        HSLColor.fromColor(palette[1]).withLightness(0.3).toColor();

    return LayoutBuilder(
      builder: (context, constraints) {
        final shortest = constraints.biggest.shortestSide;
        final side = shortest.isFinite ? shortest : 120.0;
        final iconSize = (side * 0.32).clamp(20.0, 72.0);

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: palette,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                top: -side * 0.15,
                right: -side * 0.12,
                child: _circle(side * 0.5, 0.25),
              ),
              Positioned(
                bottom: -side * 0.2,
                left: -side * 0.15,
                child: _circle(side * 0.6, 0.18),
              ),
              Center(
                child: Container(
                  padding: EdgeInsets.all(iconSize * 0.4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: iconSize, color: accent),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ProductPicture extends StatelessWidget {
  const ProductPicture({
    super.key,
    required this.imageUrl,
    required this.icon,
    required this.seed,
  });

  final String? imageUrl;
  final IconData icon;
  final String seed;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl ?? '';
    final art = ProductArt(seed: seed, icon: icon);

    if (url.isEmpty || url.contains('placehold.co')) return art;

    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => art,
      loadingBuilder: (context, child, progress) {
        return progress == null ? child : art;
      },
    );
  }
}