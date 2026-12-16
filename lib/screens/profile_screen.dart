import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../consts/app_colors.dart';
import '../providers/user_provider.dart';
import '../widgets/empty_bag.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/title_text.dart';
import 'auth/login.dart';
import 'inner_screen/wishlist.dart';
import 'inner_screen/view_recently.dart';
import 'inner_screen/tips_screen.dart';
import 'inner_screen/orders_screen.dart';
import 'admin/admin_screen.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/ProfileScreen';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final user = userProvider.user;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profil')),
        body: EmptyBagWidget(
          icon: Icons.person_outline,
          title: 'Niste prijavljeni',
          subtitle: 'Prijavite se da biste poručivali i pratili porudžbine',
          buttonText: 'Prijava / Registracija',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.mintLight,
                        child: Text(
                          user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.mintDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitlesTextWidget(label: user.name, fontSize: 18),
                            const SizedBox(height: 4),
                            SubtitleTextWidget(
                              label: user.email,
                              fontSize: 14,
                              color: AppColors.textMuted,
                            ),
                            if (user.isAdmin) ...[
                              const SizedBox(height: 8),
                              const Chip(
                                label: Text('Administrator'),
                                backgroundColor: AppColors.mintLight,
                                side: BorderSide.none,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (user.isAdmin) ...[
                const SizedBox(height: 12),
                Card(
                  color: AppColors.mintLight,
                  child: ListTile(
                    leading: const Icon(
                      Icons.admin_panel_settings_outlined,
                      color: AppColors.mintDark,
                    ),
                    title: const Text(
                      'Admin panel',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Upravljanje proizvodima, porudžbinama i savetima'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AdminScreen.routeName,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                 leading: const Icon(
                    Icons.favorite_border,
                    color: AppColors.mintDark,
                  ),
                  title: const Text('Omiljeni'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    WishlistScreen.routeName,
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.receipt_long_outlined,
                    color: AppColors.mintDark,
                  ),
                  title: const Text('Moje porudžbine'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    OrdersScreen.routeName,
                  ),
                ),
              ),
              const SizedBox(height: 12),
                Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.history,
                    color: AppColors.mintDark,
                  ),
                  title: const Text('Nedavno pregledano'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    ViewedRecentlyScreen.routeName,
                  ),
                ),
              ),
                Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.lightbulb_outline,
                    color: AppColors.mintDark,
                  ),
                  title: const Text('Saveti'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    TipsScreen.routeName,
                  ),
                ),
              ),
              const SizedBox(height: 12),  

              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => context.read<UserProvider>().logout(),
                icon: const Icon(Icons.logout),
                label: const Text('Odjavi se'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}