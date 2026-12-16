import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tips_provider.dart';
import '../../widgets/tips/tip_card.dart';

class TipsScreen extends StatelessWidget {
  static const routeName = '/TipsScreen';
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TipsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Saveti')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: provider.tips.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: TipCard(tip: provider.tips[index]),
                  ),
                );
              },
            ),
    );
  }
}