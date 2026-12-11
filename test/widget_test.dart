import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_firestore/pages/home_page.dart';

void main() {
  testWidgets('edit dialog keeps its controller alive until it closes', (
    tester,
  ) async {
    String? editedTitle;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                editedTitle = await showDialog<String>(
                  context: context,
                  builder: (_) => const EditTaskDialog(
                    initialTitle: 'Tugas awal',
                  ),
                );
              },
              child: const Text('Buka edit'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka edit'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas awal'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Tugas diperbarui');
    await tester.tap(find.text('Simpan'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(editedTitle, 'Tugas diperbarui');
    expect(tester.takeException(), isNull);
  });
}
