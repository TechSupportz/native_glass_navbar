import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:native_glass_navbar/native_glass_navbar.dart';
import 'package:native_glass_navbar_example/null_label_tabs.dart';

void main() {
  testWidgets('Testing tabs when labels are null', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: NullLabelTabs()));

    List<NativeGlassNavBarItem> allTabs = tester
        .widget<NativeGlassNavBar>(find.byType(NativeGlassNavBar))
        .tabs;

    List<String?> labels = tester
        .widget<NativeGlassNavBar>(find.byType(NativeGlassNavBar))
        .tabs
        .map((tab) => tab.label)
        .toList();

    final nullCheck = labels.every((element) => element == null);

    expect(nullCheck, isTrue);
    expect(labels.length, equals(allTabs.length));
  });
}
