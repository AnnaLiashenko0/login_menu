// Flutter single-file example: simple login screen with hardcoded credentials
// Як використовувати:
// 1) Створіть новий Flutter проект: `flutter create my_app`
// 2) Замініть вміст `lib/main.dart` на цей файл
// 3) Запустіть: `flutter run`
//
// Дані для входу збережені прямо в цьому файлі у вигляді констант:
// email: user@example.com
// password: Password123

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ---- hardcoded credentials (збережені прямо в файлі) ----
const String storedEmail = 'user@example.com';
const String storedPassword = 'Password123';
// ----------------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _tryLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Простий перевіряючий механізм: порівняння з константами у файлі
    if (email == storedEmail && password == storedPassword) {
      setState(() {
        _errorMessage = null;
      });
      // Успішний вхід — перейти на домашню сторінку
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => HomeScreen(email: email)),
      );
    } else {
      setState(() {
        _errorMessage = 'Неправильний email або пароль';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вхід')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.lock_outline, size: 72),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Введіть email';
                      }
                      if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$").hasMatch(value)) {
                        return 'Невірний формат email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Пароль',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Введіть пароль';
                      }
                      if (value.length < 6) {
                        return 'Пароль має бути не менше 6 символів';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_errorMessage != null)
                    Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        _tryLogin();
                      }
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
                      child: Text('Увійти', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () {
                      // Автозаповнення полів тестовими даними (корисно для демонстрації)
                      setState(() {
                        _emailController.text = storedEmail;
                        _passwordController.text = storedPassword;
                      });
                    },
                    child: const Text('Заповнити тестовими даними'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Інформація: дані для входу збережені прямо в цьому файлі як константи (storedEmail, storedPassword).\nНе використовуйте так у виробництві.',
              style: TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String email;
  const HomeScreen({Key? key, required this.email}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Головна')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Вітаємо, $email!', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // Вихід — повернутися на екран входу
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text('Вийти'),
            )
          ],
        ),
      ),
    );
  }
}
