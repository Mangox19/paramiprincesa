import 'package:flutter/material.dart';

// MAIN PAGES
import '../pages/home_page.dart';
import '../pages/productos_page.dart';
import '../pages/confirmar_pedido_page.dart';
import '../pages/programar_pedido_page.dart';
import '../pages/packs_admin_page.dart';
import '../pages/resenas_page.dart';
import '../pages/deliveries_page.dart';
import '../pages/cart_page.dart';
import '../pages/recetas_page.dart';
import '../pages/detalle_receta_page.dart';
import '../pages/stock_admin_page.dart';
import '../pages/reports_page.dart';
import '../pages/profile_page.dart';
import '../pages/splash_page.dart'; // 👈 IMPORTANTE

// AUTH
import '../auth/login_page.dart';
import '../auth/register_page.dart';

class AppRoutes {
  // 📍 Ahora entra primero al Splash
  static const initialRoute = '/splash';

  static Map<String, WidgetBuilder> routes = {
    // SPLASH
    '/splash': (_) => const SplashPage(),

    // AUTH
    '/login': (_) => const LoginPage(),
    '/registro': (_) => const RegisterPage(),

    // HOME
    '/home': (_) => const HomePage(),

    // USER NAVIGATION
    '/productos': (_) => const ProductosPage(),
    '/confirmar': (_) => const ConfirmarPedidoPage(),
    '/programar': (_) => const ProgramarPedidoPage(),
    '/resenas': (_) => const ResenasPage(),
    '/carrito': (_) => const CartPage(),
    '/deliveries': (_) => const DeliveriesPage(),
    '/perfil': (_) => const ProfilePage(),

    // RECETAS
    '/recetas': (_) => const RecetasPage(),
    '/detalleReceta': (_) => const DetalleRecetaPage(),

    // ADMIN
    '/packsAdmin': (_) => const PacksAdminPage(),
    '/stockAdmin': (_) => const StockAdminPage(),
    '/reportesAdmin': (_) => const ReportsPage(),
  };
}
