import 'package:flutter/material.dart';
import 'package:register_bills/config/routes/app_router.dart';
import 'package:register_bills/config/themes/app_theme.dart';

void main() {
  // main es lo primero que se ejecuta al iniciar la aplicación.
  runApp(const MyApp());
  // runApp contruye lo que contenga MyApp.
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root(raíz) of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // .router PARA USAR LA app_router con todas las rutas.
      title: 'Register Bills',
      theme: AppTheme(selectedColor: 5).theme(),
      // theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false, // Ocultar el liston que dice demo.
    );
  }
}

// Se puede crear una carpeta de core/app/app.dart para meter el MyApp.
