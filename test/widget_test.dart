import 'package:flutter_test/flutter_test.dart';
import 'package:petshop/consts/app_constants.dart';
import 'package:petshop/main.dart';

void main() {
  testWidgets('Noa Pet Shop renders initial title', (WidgetTester tester) async {
    await tester.pumpWidget(const NoaPetShopApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
  });
}