import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'presentation/orders_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const OrdersScreen(),
    );
  }
}
