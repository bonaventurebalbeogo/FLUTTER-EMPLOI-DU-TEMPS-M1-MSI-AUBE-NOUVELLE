import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_flutter_sqlite/main.dart';
import 'package:tp_flutter_sqlite/screens/home_screen.dart';
void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    
    await tester.pumpWidget(const MyApp(initialRoute: HomeScreen.routeName));


  
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);


    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

 
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
