import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _fullName = TextEditingController();
  final _address = TextEditingController();
  final _mobile = TextEditingController();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  bool _loading = false;

  void _register() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _loading = false);

    GoRouter.of(context).go('/login');
  }

  Widget buildInput({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool obscure = false,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: Colors.grey.shade300,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF101726),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icon, color: Colors.grey.shade500, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscure,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1424),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF1A2236)),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.3), blurRadius: 10)
              ],
            ),
            width: double.infinity,
            child: Column(
              children: [
                const Text(
                  "⚡ EV HUB",
                  style: TextStyle(
                    color: Color(0xFF34D399),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Create your EV Hub account",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 30),

                // Inputs
                buildInput(
                  label: "Full Name",
                  icon: Icons.person_outline,
                  controller: _fullName,
                  hint: "John Doe",
                ),
                const SizedBox(height: 18),

                buildInput(
                  label: "Address",
                  icon: Icons.home_outlined,
                  controller: _address,
                  hint: "Address",
                ),
                const SizedBox(height: 18),

                buildInput(
                  label: "Mobile No",
                  icon: Icons.phone_outlined,
                  controller: _mobile,
                  hint: "+94 71 234 5678",
                ),
                const SizedBox(height: 18),

                buildInput(
                  label: "Username",
                  icon: Icons.person_outline,
                  controller: _username,
                  hint: "johndoe123",
                ),
                const SizedBox(height: 18),

                buildInput(
                  label: "Email",
                  icon: Icons.mail_outline,
                  controller: _email,
                  hint: "you@example.com",
                ),
                const SizedBox(height: 18),

                buildInput(
                  label: "Password",
                  icon: Icons.lock_outline,
                  controller: _pass,
                  hint: "••••••••",
                  obscure: true,
                ),

                const SizedBox(height: 24),

                // Register Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF22C55E),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Register",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                  ),
                ),

                const SizedBox(height: 16),

                // Footer links
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => context.go('/login'),
                      child: const Text(
                        "Already have an account?",
                        style: TextStyle(color: Color(0xFF34D399)),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Terms \n& Conditions",
                        style: TextStyle(color: Color(0xFF34D399)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
