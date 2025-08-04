import 'package:auth_with_supabase/auth/auth_service.dart';
import 'package:auth_with_supabase/pages/register_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {


final authService = AuthService();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();


// login button pressed

void login()async{
  final email = _emailController.text;
  final password = _passwordController.text;
  

  // attempt to login

  try{
    await authService.signInWithEmailPassWord(email, password);
  } catch (e){
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
}

// build UI

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text("Login")),),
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
          const SizedBox(height: 12,),
          ElevatedButton(onPressed: login, child: const Text("Login")),
          const SizedBox(height: 12,),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage(),)),
              
          
            child: Center(child: Text("Don't have an account? Sign up?"),))
        ],
      ),
    );
  }
}