import 'package:flutter/material.dart';

import 'screen_designs.dart';

/// Ported from MainActivity.kt: a single Material surface hosting the gallery.
void main() {
  runApp(const MawaqitiApp());
}

class MawaqitiApp extends StatelessWidget {
  const MawaqitiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مواقيتي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: Ui.cream),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MawaqitiUiGallery(),
      ),
    );
  }
}
