import 'package:adel_ehab_trile_a/Widgets/custom_fild.dart';
import 'package:adel_ehab_trile_a/Screens/login_page.dart';
import 'package:adel_ehab_trile_a/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final form = GlobalKey<FormState>();
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroler = TextEditingController();
  final TextEditingController phonecontroller = TextEditingController();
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
                    "Create Account",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  CustomFild(
                    labe: "Name",
                    controller: namecontroller,
                    prfixIcon: Icons.person,
                    sufuxIcon: Icons.person,
                  ),
                  const SizedBox(height: 16),
                  CustomFild(
                    labe: "Email",
                    controller: emailcontroler,
                    prfixIcon: Icons.email,
                    sufuxIcon: Icons.email,
                  ),
                  const SizedBox(height: 16),
                  CustomFild(
                    labe: "Phone",
                    controller: phonecontroller,
                    prfixIcon: Icons.phone,
                    sufuxIcon: Icons.phone,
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
                                final success = await provider.Signin(
                                  name: namecontroller.text.trim(),
                                  email: emailcontroler.text.trim(),
                                  phone: phonecontroller.text.trim(),
                                  password: passwordcontroller.text,
                                );

                                if (!mounted) return;
                                if (success) {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const LoginPage(),
                                    ),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Account created successfully. Please log in.",
                                      ),
                                    ),
                                  );
                                  return;
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      provider.auth?.message ??
                                          "Sign up failed",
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
                          : const Text("Sign Up"),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text("Don have an account? Login"),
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
