
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tma3084_g02_102372_hotel_reservation_app/main.dart';

void main() {
  testWidgets('CozyStay reservation screen displays correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CozyStay'), findsOneWidget);
    expect(find.text('Make a Reservation'), findsOneWidget);
    expect(find.text('Guest Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Number of Guests'), findsOneWidget);
    expect(find.text('Find My Room'), findsOneWidget);
  });

  testWidgets('Empty reservation form displays four errors',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Find My Room'));
    await tester.tap(find.text('Find My Room'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please select a date'), findsNWidgets(2));
  });

  testWidgets('Available rooms display correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AvailableRoomsScreen(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 1000));

    // Check the first room.
    expect(find.text('Available Rooms'), findsOneWidget);
    expect(find.text('Standard Room'), findsOneWidget);
    expect(find.text('RM150'), findsOneWidget);

    // Scroll down to reveal the second room.
    await tester.scrollUntilVisible(
      find.text('Deluxe Room'),
      300,
    );
    await tester.pumpAndSettle();

    expect(find.text('Deluxe Room'), findsOneWidget);
    expect(find.text('RM250'), findsOneWidget);
  });
}
