import 'package:flutter/material.dart';
import 'package:walk_guide/core/utils/feedback_manager.dart';
import 'package:walk_guide/core/ui/camera_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FeedbackManager.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Circle',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.indigo.shade900),
      ),
      home: const CameraView(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(mainAxisAlignment: .center, children: []),
      ),
    );
  }
}
