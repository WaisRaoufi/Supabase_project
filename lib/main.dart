import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_project/note_page.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://hcgwohxbnvlzmegjthhf.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhjZ3dvaHhibnZsem1lZ2p0aGhmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTgwMDI2ODMsImV4cCI6MjExMzU3ODY4M30.jk8_34lg8G09jWcBNM0l6dju5r9WcIA7DNHt-YAgOVA'
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: NotePage());
  }
}
