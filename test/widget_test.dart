import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_volunteer_app/main.dart';

void main() {
  group('NGO Volunteer App Tests', () {
    testWidgets('App launches and displays home screen', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const NGOVolunteerApp());

      // Verify that the app title is displayed
      expect(find.text('Hope Foundation'), findsOneWidget);
      expect(find.text('Welcome to Hope Foundation'), findsOneWidget);
    });

    testWidgets('Navigation drawer opens and closes', (WidgetTester tester) async {
      await tester.pumpWidget(const NGOVolunteerApp());

      // Open the drawer
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      // Verify drawer content
      expect(find.text('Making a Difference Together'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Volunteer Registration'), findsOneWidget);

      // Close the drawer by tapping outside
      await tester.tapAt(const Offset(400, 300));
      await tester.pumpAndSettle();
    });

    testWidgets('Volunteer form validation works', (WidgetTester tester) async {
      await tester.pumpWidget(const NGOVolunteerApp());

      // Navigate to volunteer form
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Volunteer Registration'));
      await tester.pumpAndSettle();

      // Try to submit empty form
      await tester.tap(find.text('Register as Volunteer'));
      await tester.pumpAndSettle();

      // Verify validation messages appear
      expect(find.text('Please enter your full name'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
      expect(find.text('Please enter your city'), findsOneWidget);
    });

    testWidgets('Form accepts valid input', (WidgetTester tester) async {
      await tester.pumpWidget(const NGOVolunteerApp());

      // Navigate to volunteer form
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Volunteer Registration'));
      await tester.pumpAndSettle();

      // Fill in valid data
      await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
      await tester.enterText(find.byType(TextFormField).at(1), '1234567890');
      await tester.enterText(find.byType(TextFormField).at(2), 'New York');

      // Submit form
      await tester.tap(find.text('Register as Volunteer'));
      await tester.pumpAndSettle();

      // Wait for async operation
      await tester.pump(const Duration(seconds: 3));

      // Verify success dialog appears
      expect(find.text('Registration Successful!'), findsOneWidget);
    });

    testWidgets('Clear form button works', (WidgetTester tester) async {
      await tester.pumpWidget(const NGOVolunteerApp());

      // Navigate to volunteer form
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Volunteer Registration'));
      await tester.pumpAndSettle();

      // Fill in some data
      await tester.enterText(find.byType(TextFormField).at(0), 'Test Name');
      await tester.enterText(find.byType(TextFormField).at(1), '1234567890');

      // Clear form
      await tester.tap(find.text('Clear Form'));
      await tester.pumpAndSettle();

      // Verify fields are cleared
      expect(find.text('Test Name'), findsNothing);
      expect(find.text('1234567890'), findsNothing);
    });
  });
}