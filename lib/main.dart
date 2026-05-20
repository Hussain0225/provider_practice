import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice_app/providers/task_provider.dart';
import 'package:provider_practice_app/screens/home_screen.dart';
void main(){
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(create: (_)=>TaskProvider(),child: MyApp(),));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Provider Practice App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}