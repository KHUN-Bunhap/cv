import 'package:material_ui/material_ui.dart';

import 'page.dart';
import 'theme.dart';

void main() {
  runApp(const CvApp());
}

class CvApp extends StatelessWidget {
  const CvApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: CvColors.accent),
      scaffoldBackgroundColor: CvColors.page,
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: CvColors.accent,
        selectionColor: Color(0x330F766E),
        selectionHandleColor: CvColors.accent,
      ),
    );

    return MaterialApp(
      title: 'Khun Bunhap — CV',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: base.textTheme.apply(
          bodyColor: CvColors.body,
          displayColor: CvColors.ink,
        ),
      ),
      home: const CvPage(),
    );
  }
}
