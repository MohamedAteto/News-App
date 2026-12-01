import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:news_app/screens/signup_screen.dart';
import 'package:news_app/widgets/custom_field.dart';
import 'package:provider/provider.dart';

class LoginScreens extends StatelessWidget {
  LoginScreens({super.key});
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Center(
                  child: CircleAvatar(
                    radius: 46,
                    backgroundColor: Color(0xffe8eef5),
                    child: Icon(
                      Icons.newspaper_rounded,
                      size: 48,
                      color: Color(0xff123B63),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  "Welcome back",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff172b3d),
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  "Sign in to catch up on the latest stories.",
                  style: TextStyle(
                    color: Colors.blueGrey.shade600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 30),
                CustomField(
                  label: "Email",
                  prefixIcon: Icons.email,
                  sufixIcon: Icons.email,
                  controller: email,
                ),
                const SizedBox(height: 16),
                CustomField(
                  label: "Password",
                  sufixIcon: Icons.lock,
                  prefixIcon: Icons.lock,
                  controller: password,
                  obscure: true,
                ),
                const SizedBox(height: 26),
                ElevatedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      final success = await providerObject.userLogin(
                        email: email.text,
                        password: password.text,
                      );
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            providerObject.auth?.message ?? 'Please try again',
                          ),
                          backgroundColor: success
                              ? Colors.green
                              : Colors.deepOrange,
                        ),
                      );

                      if (success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      }
                    }
                  },
                  child: const Text("Sign In"),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        "New here? ",
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SignupScreen()),
                        ),
                        child: const Text(
                          "Create an account",
                          style: TextStyle(
                            color: Color(0xff123B63),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
