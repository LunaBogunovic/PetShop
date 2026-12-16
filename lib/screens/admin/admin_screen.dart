import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/pet_types.dart';
import '../../models/order_model.dart';
import '../../models/product_model.dart';
import '../../models/tip_model.dart';
import '../../providers/order_provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/tips_provider.dart';
import '../../services/format.dart';
import '../../services/my_app_functions.dart';

class AdminScreen extends StatelessWidget {
  static const routeName = '/AdminScreen';
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Admin panel',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const TabBar(
            labelColor: AppColors.mintDark,
            indicatorColor: AppColors.mintDark,
            tabs: [
              Tab(icon: Icon(Icons.inventory_2_outlined), text: 'Proizvodi'),
              Tab(icon: Icon(Icons.receipt_long_outlined), text: 'Porudžbine'),
              Tab(icon: Icon(Icons.lightbulb_outline), text: 'Saveti'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AdminProductsTab(),
            _AdminOrdersTab(),
            _AdminTipsTab(),
          ],
        ),
      ),
    );
  }
}

// ==================== 1. TAB: PROIZVODI ====================
class _AdminProductsTab extends StatelessWidget {
  const _AdminProductsTab();

  void _openProductForm(BuildContext context, {ProductModel? existing}) {
    final productsProvider = context.read<ProductsProvider>();
    final allSlugs = <String>[];
    for (final c in productsProvider.categories) {
      if (c.children.isEmpty) {
        allSlugs.add(c.slug);
      } else {
        allSlugs.addAll(c.children.map((ch) => ch.slug));
      }
    }

    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final subCtrl = TextEditingController(text: existing?.subtitle ?? '');
    final priceCtrl = TextEditingController(
      text: existing != null ? existing.price.round().toString() : '',
    );
    final stockCtrl = TextEditingController(
      text: existing != null ? existing.stock.toString() : '10',
    );
    final badgeCtrl = TextEditingController(text: existing?.badge ?? '');
    final imgCtrl = TextEditingController(
      text: existing != null && existing.images.isNotEmpty
          ? existing.images.first
          : '',
    );

    String selectedCategory = existing?.categorySlug ??
        (allSlugs.isNotEmpty ? allSlugs.first : 'suva-hrana');
    final selectedPets = Set<String>.from(existing?.petTypes ?? ['pas']);
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    existing == null ? 'Novi proizvod' : 'Izmena proizvoda',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Naziv *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Unesite naziv' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: subCtrl,
                    decoration: const InputDecoration(labelText: 'Kratak opis'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: priceCtrl,
                          keyboardType: TextInputType.number,
                          decoration:
                              const InputDecoration(labelText: 'Cena (RSD) *'),
                          validator: (v) =>
                              (double.tryParse(v ?? '') == null) ? 'Unesite broj' : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: stockCtrl,
                          keyboardType: TextInputType.number,
                          decoration:
                              const InputDecoration(labelText: 'Zalihe (kom) *'),
                          validator: (v) =>
                              (int.tryParse(v ?? '') == null) ? 'Unesite broj' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: allSlugs.contains(selectedCategory)
                        ? selectedCategory
                        : null,
                    decoration: const InputDecoration(labelText: 'Kategorija'),
                    items: allSlugs
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setModalState(() => selectedCategory = val);
                    },
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Vrsta ljubimca:',
                    style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                  ),
                  Wrap(
                    spacing: 6,
                    children: petTypeLabels.entries.map((entry) {
                      final isSelected = selectedPets.contains(entry.key);
                      return FilterChip(
                        label: Text(entry.value),
                        selected: isSelected,
                        selectedColor: AppColors.mintLight,
                        onSelected: (val) {
                          setModalState(() {
                            if (val) {
                              selectedPets.add(entry.key);
                            } else if (selectedPets.length > 1) {
                              selectedPets.remove(entry.key);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: badgeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Bedž (opciono, npr. Novo, Akcija)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: imgCtrl,
                    decoration: const InputDecoration(
                      labelText: 'URL slike (opciono)',
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        final model = ProductModel(
                          id: existing?.id ??
                              'prod_${DateTime.now().millisecondsSinceEpoch}',
                          name: nameCtrl.text.trim(),
                          subtitle: subCtrl.text.trim(),
                          price: double.parse(priceCtrl.text.trim()),
                          categorySlug: selectedCategory,
                          petTypes: selectedPets.toList(),
                          images: imgCtrl.text.trim().isEmpty
                              ? [
                                  'https://placehold.co/600x450/BFE8D6/2F8F7A/png?text=${Uri.encodeComponent(nameCtrl.text.trim())}'
                                ]
                              : [imgCtrl.text.trim()],
                          badge: badgeCtrl.text.trim().isEmpty
                              ? null
                              : badgeCtrl.text.trim(),
                          stock: int.parse(stockCtrl.text.trim()),
                        );

                        if (existing == null) {
                          productsProvider.addProduct(model);
                        } else {
                          productsProvider.updateProduct(model);
                        }
                        Navigator.pop(ctx);
                      },
                      child: Text(existing == null ? 'Dodaj proizvod' : 'Sačuvaj izmene'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final products = provider.products;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.mintDark,
        foregroundColor: Colors.white,
        onPressed: () => _openProductForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Dodaj proizvod'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];
              return Card(
                child: ListTile(
                  title: Text(
                    p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${formatPrice(p.price)} • Stanje: ${p.stock} kom (${p.categorySlug})',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, color: AppColors.mintDark),
                        onPressed: () => _openProductForm(context, existing: p),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          MyAppFunctions.showErrorOrWarningDialog(
                            context: context,
                            subtitle: 'Obrisati proizvod "${p.name}"?',
                            isError: false,
                            fct: () => provider.deleteProduct(p.id),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ==================== 2. TAB: PORUDŽBINE ====================
class _AdminOrdersTab extends StatelessWidget {
  const _AdminOrdersTab();

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    final orders = orderProvider.allOrders;

    if (orders.isEmpty) {
      return const Center(
        child: Text(
          'Trenutno nema porudžbina u sistemu.',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Porudžbina ${order.id} • ${order.fullName}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          formatPrice(order.total),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.mintDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${order.dateText} | ${order.phone}, ${order.address}',
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text('Status: '),
                        const SizedBox(width: 8),
                        DropdownButton<OrderStatus>(
                          value: order.status,
                          items: OrderStatus.values
                              .map(
                                (s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(s.label),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              orderProvider.updateStatus(order.id, val);
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==================== 3. TAB: SAVETI ====================
class _AdminTipsTab extends StatelessWidget {
  const _AdminTipsTab();

  void _openTipForm(BuildContext context, {TipModel? existing}) {
    final tipsProvider = context.read<TipsProvider>();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final summaryCtrl = TextEditingController(text: existing?.summary ?? '');
    final contentCtrl = TextEditingController(text: existing?.content ?? '');
    String petType = existing?.petType ?? 'pas';
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    existing == null ? 'Novi savet' : 'Izmena saveta',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Naslov saveta *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Unesite naslov' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: summaryCtrl,
                    decoration: const InputDecoration(labelText: 'Kratak sažetak *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Unesite sažetak' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: contentCtrl,
                    maxLines: 4,
                    decoration: const InputDecoration(labelText: 'Tekst saveta *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Unesite tekst' : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: petTypeLabels.containsKey(petType) ? petType : 'pas',
                    decoration: const InputDecoration(labelText: 'Vrsta ljubimca'),
                    items: petTypeLabels.entries
                        .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setModalState(() => petType = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        final tip = TipModel(
                          id: existing?.id ??
                              't_${DateTime.now().millisecondsSinceEpoch}',
                          title: titleCtrl.text.trim(),
                          summary: summaryCtrl.text.trim(),
                          content: contentCtrl.text.trim(),
                          petType: petType,
                        );
                        if (existing == null) {
                          tipsProvider.addTip(tip);
                        } else {
                          tipsProvider.updateTip(tip);
                        }
                        Navigator.pop(ctx);
                      },
                      child: Text(existing == null ? 'Objavi savet' : 'Sačuvaj izmene'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TipsProvider>();
    final tips = provider.tips;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.mintDark,
        foregroundColor: Colors.white,
        onPressed: () => _openTipForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Dodaj savet'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            itemCount: tips.length,
            itemBuilder: (context, index) {
              final tip = tips[index];
              return Card(
                child: ListTile(
                  title: Text(
                    tip.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    tip.summary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, color: AppColors.mintDark),
                        onPressed: () => _openTipForm(context, existing: tip),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          MyAppFunctions.showErrorOrWarningDialog(
                            context: context,
                            subtitle: 'Obrisati savet "${tip.title}"?',
                            isError: false,
                            fct: () => provider.deleteTip(tip.id),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}