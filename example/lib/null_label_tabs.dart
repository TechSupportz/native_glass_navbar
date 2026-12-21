import 'package:material_ui/material_ui.dart';
import 'package:native_glass_navbar/native_glass_navbar.dart';

class NullLabelTabs extends StatefulWidget {
  const NullLabelTabs({super.key});

  @override
  State<NullLabelTabs> createState() => _NullLabelTabsState();
}

class _NullLabelTabsState extends State<NullLabelTabs> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text('Basic Tabs without labels')),
      body: Center(
        child: Text(
          'Selected Index: $_currentIndex',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: NativeGlassNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        tabs: const [
          NativeGlassNavBarItem(symbol: 'house.fill'),
          NativeGlassNavBarItem(symbol: 'tray.fill'),
          NativeGlassNavBarItem(symbol: 'bell.fill'),
        ],
      ),
    );
  }
}
