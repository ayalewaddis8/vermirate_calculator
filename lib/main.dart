
import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const VermiRateApp());
}

class VermiRateApp extends StatelessWidget {
  const VermiRateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VermiRate Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
