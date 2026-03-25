import 'package:flutter/material.dart';
import 'package:product_seller/presentation/blocs/user_blocs.dart';
import 'package:provider/provider.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    late UserProvider userProvider;

    // Debugging Provider access
    try {
      userProvider = Provider.of<UserProvider>(context, listen: true);
      debugPrint('✅ UserProvider found in context');
    } catch (e) {
      debugPrint('❌ Error: UserProvider not found! $e');
      rethrow;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 32),
            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () async {
                debugPrint('🔹 Login button pressed');
                final username = _usernameController.text.trim();
                final password = _passwordController.text.trim();
                debugPrint('📝 Username: $username, Password: $password');

                if (username.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter both username and password')),
                  );
                  return;
                }

                setState(() => _loading = true);

                try {
                  final success = await userProvider.login(username, password);
                  debugPrint('⚡ Login success: $success');

                  setState(() => _loading = false);

                  if (success) {
                    debugPrint('➡ Navigating to HomePage');
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Login failed')),
                    );
                  }
                } catch (e) {
                  debugPrint('❌ Login error: $e');
                  setState(() => _loading = false);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
