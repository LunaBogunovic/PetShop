import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../screens/inner_screen/orders_screen.dart';
import '../../services/format.dart';
import '../auth_text_field.dart';

class CheckoutSheet extends StatefulWidget {
  const CheckoutSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const CheckoutSheet(),
    );
  }

  @override
  State<CheckoutSheet> createState() => _CheckoutSheetState();
}

class _CheckoutSheetState extends State<CheckoutSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: context.read<UserProvider>().user?.name ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  String? _required(String? value, String message) {
    if (value == null || value.trim().length < 3) return message;
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final cart = context.read<CartProvider>();
    final user = context.read<UserProvider>().user;
    if (user == null || cart.itemList.isEmpty) return;

    context.read<OrderProvider>().placeOrder(
          userId: user.id,
          items: cart.itemList,
          total: cart.total,
          fullName: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
          address: _addressController.text.trim(),
        );
    cart.clear();

    final navigator = Navigator.of(context);
    navigator.pop();
    navigator.pushNamed(OrdersScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final total = context.watch<CartProvider>().total;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Podaci za isporuku',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: _nameController,
                label: 'Ime i prezime',
                icon: Icons.person_outline,
                validator: (v) => _required(v, 'Unesite ime i prezime'),
              ),
              const SizedBox(height: 12),
              AuthTextField(
                controller: _phoneController,
                label: 'Telefon',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: (v) => _required(v, 'Unesite broj telefona'),
              ),
              const SizedBox(height: 12),
              AuthTextField(
                controller: _addressController,
                label: 'Adresa',
                icon: Icons.location_on_outlined,
                validator: (v) => _required(v, 'Unesite adresu'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: Text('Potvrdi porudžbinu (${formatPrice(total)})'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}