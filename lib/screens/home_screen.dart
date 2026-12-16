import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_colors.dart';
import '../consts/app_constants.dart';
import '../providers/products_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/about_section.dart';
import '../widgets/app_drawer.dart';
import '../widgets/products/latest_arrival.dart';
import '../widgets/title_text.dart';
import 'inner_screen/product_details.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final userProvider = context.watch<UserProvider>();
    final latest = provider.latestProducts(6);
    final firstName = userProvider.isLoggedIn
        ? userProvider.user?.name.split(' ').first
        : null;

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.pets, color: AppColors.mintDark, size: 22),
            SizedBox(width: 8),
            Text(
              AppConstants.appName,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
      body: provider.isLoading && provider.categories.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [AppColors.mintDark, AppColors.mint],
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              firstName == null
                                  ? 'Dobrodošli!'
                                  : 'Zdravo, $firstName!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Sve što vašem ljubimcu treba, na jednom mestu.',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: () => Navigator.pushNamed(
                                context,
                                SearchScreen.routeName,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.search,
                                      color: AppColors.textMuted,
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Pretražite proizvode',
                                      style: TextStyle(
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (latest.isNotEmpty) ...[
                        const SizedBox(height: 28),
                        const TitlesTextWidget(label: 'Najnovije'),
                        const SizedBox(height: 12),
                        for (final product in latest)
                          LatestArrivalWidget(
                            product: product,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsScreen(product: product),
                              ),
                            ),
                          ),
                      ],
                      const SizedBox(height: 16),
                      const AboutSection(),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}