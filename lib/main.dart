import 'package:flutter/material.dart';
import 'package:mini_mart/config/theme/app_theme.dart';
import 'package:mini_mart/core/router/app_router.dart';
import 'package:mini_mart/data/datasources/product_datasource.dart';
import 'package:mini_mart/domain/repositories/product_repository_impl.dart';
import 'package:mini_mart/presentation/providers/cart_provider.dart';
import 'package:mini_mart/presentation/providers/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Setup dependencies
    final dataSource = ProductRemoteDataSource();
    final repository = ProductRepositoryImpl(dataSource);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsProvider(repository)),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp.router(
        title: 'Mini Mart Shop App',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        // theme: ThemeData(
        //   primarySwatch: Colors.blue,
        //   elevatedButtonTheme: ElevatedButtonThemeData(
        //     style: ElevatedButton.styleFrom(
        //       backgroundColor: Colors.blue,
        //       foregroundColor: Colors.white,
        //     ),
        //   ),
        // ),
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light, // can switch to system if needed
        routerConfig: AppRouter.router, // GoRouter
      ),
    );
  }
}
