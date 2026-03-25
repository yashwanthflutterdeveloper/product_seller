import 'package:flutter/material.dart';
import 'package:product_seller/presentation/pages/login_page.dart';
import 'home_page.dart'; // Import the next page

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));

    // Navigate when animation completes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF9933), // Saffron color
      body: Center(
        child: SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: const ThreeDEffectText(text: 'Products Seller'),
          ),
        ),
      ),
    );
  }
}

class ThreeDEffectText extends StatelessWidget {
  final String text;
  const ThreeDEffectText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Black border
        Text(
          text,
          style: TextStyle(
            fontSize: 48,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 10
              ..color = Colors.black,
          ),
        ),
        // White fill with shadows
        Text(
          text,
          style: TextStyle(
            fontSize: 48,
            color: Colors.white,
            shadows: const [
              Shadow(
                offset: Offset(2, 5),
                blurRadius: 10,
                color: Colors.black54,
              ),
              Shadow(
                offset: Offset(5, 5),
                blurRadius: 5,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
