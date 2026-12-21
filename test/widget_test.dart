import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:classwork3/main.dart';

void main() {
  testWidgets('dashboard shows tools and student details', (tester) async {
    await tester.pumpWidget(const ClassworkApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Area of a circle'), findsOneWidget);
    expect(find.text('Arithmetic operations'), findsOneWidget);
    expect(find.text('Simple interest'), findsOneWidget);
    expect(find.text('Student details'), findsOneWidget);
    expect(find.text('Circle'), findsOneWidget);
    expect(find.text('Arithmetic'), findsOneWidget);
    expect(find.text('Interest'), findsOneWidget);
    expect(find.text('Students'), findsOneWidget);
  });

  testWidgets('calculates the area of a circle', (tester) async {
    await tester.pumpWidget(const ClassworkApp());

    await tester.tap(find.text('Area of a circle'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '5');
    await tester.tap(find.text('Calculate'));
    await tester.pump();

    expect(find.text('Area: 78.54'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard'), findsOneWidget);
  });

  testWidgets('calculates arithmetic and simple interest', (tester) async {
    await tester.pumpWidget(const ClassworkApp());

    await tester.tap(find.text('Arithmetic operations'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), '8');
    await tester.enterText(find.byType(TextField).at(1), '6');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Result: 14.00'), findsOneWidget);

    await tester.tap(find.text('Interest'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), '1000');
    await tester.enterText(find.byType(TextField).at(1), '5');
    await tester.enterText(find.byType(TextField).at(2), '2');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Simple interest: 100.00'), findsOneWidget);
  });

  testWidgets('requires confirmation before deleting a student', (
    tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());
    await tester.tap(find.text('Student details'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Delete Aarav Sharma'));
    await tester.pumpAndSettle();
    expect(find.text('Delete student?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete Aarav Sharma'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsNothing);
    expect(find.text('Maya Thapa'), findsOneWidget);
  });
}
