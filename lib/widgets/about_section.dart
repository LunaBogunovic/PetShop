import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_colors.dart';
import '../providers/products_provider.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<ProductsProvider>().products.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.mintLight,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.pets,
                  size: 20,
                  color: AppColors.mintDark,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'O nama',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Noa Pet Shop je prodavnica za kućne ljubimce iz Novog Sada. '
            'Od 2019. godine brinemo da psi, mačke, ribe, ptice i glodari '
            'imaju sve što im treba, od hrane i igračaka do nege i opreme.',
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const _Stat(value: '2019.', label: 'osnovani'),
              _Stat(value: '$count', label: 'proizvoda'),
              const _Stat(value: '5', label: 'vrsta ljubimaca'),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 6),
          const _InfoRow(
            icon: Icons.location_on_outlined,
            text: 'Bulevar oslobođenja 45, Novi Sad',
          ),
          const _InfoRow(
            icon: Icons.phone_outlined,
            text: '021 555 0123',
          ),
          const _InfoRow(
            icon: Icons.camera_alt_outlined,
            text: '@noa_petshop_ns',
          ),
          const _InfoRow(
            icon: Icons.schedule,
            text: 'Pon–Pet 9–20h, Sub 9–15h',
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.mintDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.mintDark),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}