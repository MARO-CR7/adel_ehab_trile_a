import 'package:adel_ehab_trile_a/Screens/SignUp_screen.dart';
import 'package:adel_ehab_trile_a/Screens/notes_page.dart';
import 'package:adel_ehab_trile_a/Widgets/custom_fild.dart';
import 'package:adel_ehab_trile_a/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final form = GlobalKey<FormState>();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: form,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Notes App",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  CustomFild(
                    labe: "Email",
                    controller: emailcontroller,
                    prfixIcon: Icons.email,
                    sufuxIcon: Icons.email,
                  ),
                  const SizedBox(height: 16),
                  CustomFild(
                    labe: "Password",
                    controller: passwordcontroller,
                    prfixIcon: Icons.lock,
                    sufuxIcon: Icons.visibility,
                    ousure: true,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (!form.currentState!.validate()) return;

                              setState(() => isLoading = true);
                              try {
                                final success = await provider.LoginUser(
                                  email: emailcontroller.text.trim(),
                                  password: passwordcontroller.text,
                                );

                                if (!mounted) return;
                                if (success) {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const NotesPage(),
                                    ),
                                  );
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      success
                                          ? "Login successfully"
                                          : provider.auth?.message ??
                                                "Login failed",
                                    ),
                                  ),
                                );
                              } catch (error) {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(error.toString())),
                                );
                              } finally {
                                if (mounted) {
                                  setState(() => isLoading = false);
                                }
                              }
                            },
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Login"),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const SignupScreen(),
                        ),
                      );
                    },
                    child: const Text("Don't have an account? Sign Up"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
