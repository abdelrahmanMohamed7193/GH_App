import 'package:aqarat/core/widgets/custom_cached_network_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Blank image url shows fallback immediately without network',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 118,
            height: 88,
            child: CustomNetWorkImage(
              imageUrl: '',
              raduis: 0,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.home_work_outlined), findsOneWidget);
    expect(find.byType(CachedNetworkImage), findsNothing);
  });
}
