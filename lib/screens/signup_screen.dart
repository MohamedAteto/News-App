import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/screens/login_screen.dart';
import 'package:news_app/widgets/custom_field.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const Center(
                  child: CircleAvatar(
                    radius: 42,
                    backgroundColor: Color(0xffe8eef5),
                    child: Icon(
                      Icons.person_add_alt_1_rounded,
                      size: 42,
                      color: Color(0xff123B63),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Join the news",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xff172b3d),
                    fontSize: 32,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Create an account to stay in the know.",
                  style: TextStyle(
                    color: Colors.blueGrey.shade600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 25),
                CustomField(
                  label: "Name",
                  prefixIcon: Icons.person,
                  sufixIcon: Icons.person,
                  controller: name,
                ),
                const SizedBox(height: 14),
                CustomField(
                  label: "Phone",
                  prefixIcon: Icons.phone,
                  sufixIcon: Icons.phone,
                  controller: phone,
                ),
                const SizedBox(height: 14),
                CustomField(
                  label: "Email",
                  prefixIcon: Icons.email,
                  sufixIcon: Icons.email,
                  controller: email,
                ),
                const SizedBox(height: 14),
                CustomField(
                  label: "Password",
                  prefixIcon: Icons.lock,
                  sufixIcon: Icons.lock,
                  controller: password,
                  obscure: true,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    final success = await providerObject.userRegister(
                      name: name.text,
                      email: email.text,
                      phone: phone.text,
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
                        MaterialPageRoute(builder: (context) => LoginScreens()),
                      );
                    }
                  },
                  child: const Text("Create account"),
                ),
                const SizedBox(height: 14),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreens()),
                        ),
                        child: const Text(
                          "Sign in",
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
