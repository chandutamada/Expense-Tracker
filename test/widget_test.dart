import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker_pro/main.dart';
import 'package:expense_tracker_pro/widgets/custom_text_field.dart';
import 'package:expense_tracker_pro/widgets/expense_card.dart';
import 'package:expense_tracker_pro/widgets/category_chip.dart';
import 'package:expense_tracker_pro/models/expense.dart';
import 'package:expense_tracker_pro/models/category.dart';

void main() {
  group('Widget Tests', () {
    testWidgets('CustomTextField renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              label: 'Test Field',
              hint: 'Enter text',
            ),
          ),
        ),
      );

      expect(find.text('Test Field'), findsOneWidget);
      expect(find.text('Enter text'), findsOneWidget);
    });

    testWidgets('CustomTextField with required field shows asterisk', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomTextField(
              label: 'Required Field',
              isRequired: true,
            ),
          ),
        ),
      );

      // Check that the required asterisk is displayed
      expect(find.text('Required Field'), findsOneWidget);
      expect(find.text('*'), findsOneWidget);
    });

    testWidgets('ExpenseCard displays expense information', (WidgetTester tester) async {
      final expense = Expense(
        title: 'Test Expense',
        amount: 50.0,
        categoryId: 'food',
        date: DateTime.now(),
        description: 'Test description',
      );

      final category = Category(
        id: 'food',
        name: 'Food',
        icon: Icons.restaurant,
        color: Colors.green,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ExpenseCard(
              expense: expense,
              category: category,
            ),
          ),
        ),
      );

      expect(find.text('Test Expense'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('\$50.00'), findsOneWidget);
    });

    testWidgets('CategoryChip displays category information', (WidgetTester tester) async {
      final category = Category(
        id: 'food',
        name: 'Food',
        icon: Icons.restaurant,
        color: Colors.green,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CategoryChip(
              category: category,
            ),
          ),
        ),
      );

      expect(find.text('Food'), findsOneWidget);
      expect(find.byIcon(Icons.restaurant), findsOneWidget);
    });

    testWidgets('CategoryChip shows selection state', (WidgetTester tester) async {
      final category = Category(
        id: 'food',
        name: 'Food',
        icon: Icons.restaurant,
        color: Colors.green,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CategoryChip(
              category: category,
              isSelected: true,
            ),
          ),
        ),
      );

      // The chip should have different styling when selected
      expect(find.text('Food'), findsOneWidget);
    });
  });
}