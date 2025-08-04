import 'package:auth_with_supabase/auth/auth_service.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {



    final authService = AuthService();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _confirmPasswordController = TextEditingController();

  // sign up button pressed
  void signUp ()async{
    final email = _emailController.text;
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password != confirmPassword){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match"),),
      );
      return;
    }

    // attempt sign up

    try {
      await authService.signUpWithEmailPassWord(email, password);

      // pop register page
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"),),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Sign Up")),),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 50),
        children: [
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: "Email",
            ),
          ),
          TextField(
            obscureText: true,
            controller: _passwordController,
            decoration: const InputDecoration(
              labelText: "Password",
            ),
          ),
          TextField(
            obscureText: true,
            controller: _confirmPasswordController,
            decoration: const InputDecoration(
              labelText: "Confirm Password",
            ),
          ),
          const SizedBox(height: 12,),
          ElevatedButton(onPressed: signUp, child: const Text("Sign Up")),
          const SizedBox(height: 12,),
          
        ],
      ),
    );
  }
}