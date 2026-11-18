import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:news_app/widgets/custom_field.dart';
import 'package:provider/provider.dart';

class LoginScreens extends StatelessWidget {
  LoginScreens({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Text(
              "Login",
              style: TextStyle(
                fontWeight: .bold,
                color: Colors.black,
                fontSize: 24,
              ),
            ),
            CustomField(
              label: "Email",
              prefixIcon: Icons.email,
              sufixIcon: Icons.email,
              controller: email,
            ),
            CustomField(
              label: "Password",
              sufixIcon: Icons.lock,
              prefixIcon: Icons.lock,
              controller: password,
              obscure: true,
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final success = await providerObject.userLogin(
                    email: email.text,
                    password: password.text,
                  );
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
              child: const Text(
                "Login",
                style: TextStyle(color: Colors.deepOrange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
