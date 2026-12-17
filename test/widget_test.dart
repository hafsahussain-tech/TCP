import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcp/app/app.dart';

void main() {
  testWidgets('TCP splash screen renders', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TcpApp(),
      ),
    );

    expect(find.text('TCP'), findsOneWidget);
    expect(find.text('Track. Connect. Predict.'), findsOneWidget);
  });
}
