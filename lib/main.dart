import 'package:flutter_application_1/config/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentacion/screen/chat_screen.dart';
import 'package:flutter_application_1/presentacion/providers/chat_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ChatProvider())],

      child: MaterialApp(
        title: "Chat Si - No App",
        debugShowCheckedModeBanner: false,
        theme: AppTheme(selecColor: 2).theme(),
        home: Chat(),
      ),
    );
  }
}
