import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/screens/home_screen.dart';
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
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            const Text(
              "Sign Up",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 24,
              ),
            ),
            CustomField(
              label: "Name",
              prefixIcon: Icons.person,
              sufixIcon: Icons.person,
              controller: name,
            ),
            CustomField(
              label: "Phone",
              prefixIcon: Icons.phone,
              sufixIcon: Icons.phone,
              controller: phone,
            ),
            CustomField(
              label: "Email",
              prefixIcon: Icons.email,
              sufixIcon: Icons.email,
              controller: email,
            ),
            CustomField(
              label: "Password",
              prefixIcon: Icons.lock,
              sufixIcon: Icons.lock,
              controller: password,
              obscure: true,
            ),
            ElevatedButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;

                final success = await providerObject.userRegister(
                  name: name.text,
                  email: email.text,
                  phone: phone.text,
                  password: password.text,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      providerObject.auth?.message ?? 'Please try again',
                    ),
                    backgroundColor: success ? Colors.green : Colors.deepOrange,
                  ),
                );

                if (success) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreens()),
                  );
                }
              },
              child: const Text(
                "Sign Up",
                style: TextStyle(color: Colors.deepOrange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
