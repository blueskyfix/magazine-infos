import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite1/main.dart';

void main() {
  testWidgets('Le bouton Click affiche le message', (tester) async {
    await tester.pumpWidget(const MonAppli());
    expect(find.text('Magazine Infos'), findsOneWidget);
    expect(find.text('Tu as cliqué dessus'), findsNothing);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('Tu as cliqué dessus'), findsOneWidget);
  });
}
