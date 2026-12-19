import 'package:material_ui/material_ui.dart';

import 'pages/main_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SipakabajiApp());
}

class SipakabajiApp extends StatelessWidget {
  const SipakabajiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sipakabaji',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShell(),
    );
  }
}
