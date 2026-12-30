import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite1/main.dart';

void main() {
  testWidgets('Le bouton Click affiche le message', (tester) async {
    // taille d'un téléphone (le test est en 800x600 par défaut)
    await tester.binding.setSurfaceSize(const Size(411, 891));
    await tester.pumpWidget(const MonAppli());
    expect(find.text('Magazine Infos'), findsOneWidget);
    expect(find.text('PARTAGE'), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(3));
    expect(find.text('Tu as cliqué dessus'), findsNothing);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    expect(find.text('Tu as cliqué dessus'), findsOneWidget);
  });
}
