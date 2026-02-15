// lib/routes/app_router.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:register_bills/screens/screens.dart';

// Usar name: en tus rutas. sin el no se puede usar gonamed ni pushnamed
// Usar pageBuilder: con MaterialPage, CupertinoPage, o CustomTransitionPage.

final appRouter = GoRouter(
  initialLocation: '/board',
  routes: [
    // BOARD == TABLERO.
    GoRoute(
      path: "/board", // url real o que se muestra
      name: "board_screen", // alias unico (identificador de la ruta)
      pageBuilder:
          (context, state) =>
              MaterialPage(key: state.pageKey, child: BoardScreen()),
    ),
    // FORM == REGISTRAR EL GASTO DE UN DIA.
    GoRoute(
      path: "/form",
      name: "form_screen",
      pageBuilder:
          (context, state) =>
              MaterialPage(key: state.pageKey, child: FormScreen()),
    ),
  ],
);
