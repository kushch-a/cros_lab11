import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ColorState()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RGB Color Picker',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const RGBHomePage(),
    );
  }
}

// ---------------------------------------------------------
// 1. MODEL (State Management)
// Клас стану, що зберігає значення R, G, B та повідомляє про зміни
// ---------------------------------------------------------
class ColorState with ChangeNotifier {
  double _red = 0;
  double _green = 0;
  double _blue = 0;

  double get red => _red;
  double get green => _green;
  double get blue => _blue;

  // Повертає об'єкт Color на основі поточних значень
  Color get currentColor => Color.fromRGBO(
    _red.toInt(),
    _green.toInt(),
    _blue.toInt(),
    1.0,
  );

  void setRed(double value) {
    _red = value;
    notifyListeners();
  }

  void setGreen(double value) {
    _green = value;
    notifyListeners();
  }

  void setBlue(double value) {
    _blue = value;
    notifyListeners();
  }
}

// ---------------------------------------------------------
// 2. MAIN SCREEN
// ---------------------------------------------------------
class RGBHomePage extends StatelessWidget {
  const RGBHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        backgroundColor: Colors.deepPurple[100],
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Кастомний віджет прев'ю (вимога завдання)
            ColorPreviewWidget(),

            SizedBox(height: 50),

            // Кастомний віджет секції слайдерів (вимога завдання)
            SlidersSectionWidget(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// 3. CUSTOM WIDGET: PREVIEW
// Віджет, що відповідає за відображення квадрату з кольором
// ---------------------------------------------------------
class ColorPreviewWidget extends StatelessWidget {
  const ColorPreviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // watch слухає зміни в ColorState і перебудовує віджет
    final colorState = context.watch<ColorState>();

    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: colorState.currentColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// 4. CUSTOM WIDGET: SLIDERS SECTION
// Віджет, що містить логіку вводу даних
// ---------------------------------------------------------
class SlidersSectionWidget extends StatelessWidget {
  const SlidersSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Тут також використовуємо watch, щоб слайдери рухались при зміні значень
    final colorState = context.watch<ColorState>();

    return Column(
      children: [
        _buildSingleSlider(
          label: 'Red',
          value: colorState.red,
          color: Colors.red,
          onChanged: (val) => context.read<ColorState>().setRed(val),
        ),
        _buildSingleSlider(
          label: 'Green',
          value: colorState.green,
          color: Colors.green,
          onChanged: (val) => context.read<ColorState>().setGreen(val),
        ),
        _buildSingleSlider(
          label: 'Blue',
          value: colorState.blue,
          color: Colors.blue,
          onChanged: (val) => context.read<ColorState>().setBlue(val),
        ),
      ],
    );
  }

  // Допоміжний метод для побудови одного рядка слайдера, щоб не дублювати код
  Widget _buildSingleSlider({
    required String label,
    required double value,
    required Color color,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ${value.toInt()}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Slider(
          value: value,
          min: 0,
          max: 255,
          activeColor: Colors.deepPurple, // Як на відео
          thumbColor: Colors.deepPurple,
          onChanged: onChanged,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}