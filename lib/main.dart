import 'package:flutter/material.dart';
import 'package:product_seller/domain/repositories/user_repository.dart';
import 'package:product_seller/injection/injection.dart';
import 'package:product_seller/presentation/blocs/cart_blocs.dart';
import 'package:product_seller/presentation/blocs/user_blocs.dart';
import 'package:product_seller/presentation/pages/splash_page.dart';
import 'package:provider/provider.dart';


void main ()async{
  WidgetsFlutterBinding.ensureInitialized();
  await init(); // from injection.dart

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => sl<UserProvider>(), // get from GetIt
        ),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => sl<UserProvider>()),

        // Add other providers here if needed
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
