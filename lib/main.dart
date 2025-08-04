import 'package:auth_with_supabase/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{

  //supabase setup
  await Supabase.initialize(
    url: 'https://pgfmmoxjpitiwbjinefn.supabase.co' ,
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBnZm1tb3hqcGl0aXdiamluZWZuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQzMDMyNzgsImV4cCI6MjA2OTg3OTI3OH0.5Y08yuxPhM5NutIyH8QFEgXQh16JVqkFzdwQLuaDtZY',
    
  );




  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}
