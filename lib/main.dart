import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const MoodHomePage(),
    );
  }
}

class Mood {
  final String name;
  final Color color;
  final IconData icon;
  final String message;
  final String extraMessage;
  final double size;
  final double borderRadius;

  const Mood({
    required this.name,
    required this.color,
    required this.icon,
    required this.message,
    required this.extraMessage,
    required this.size,
    required this.borderRadius,
  });
}

class MoodHomePage extends StatefulWidget {
  const MoodHomePage({super.key});

  @override
  State<MoodHomePage> createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  final List<Mood> moods = const [
    Mood(
      name: 'Feliz',
      color: Colors.amber,
      icon: Icons.sentiment_very_satisfied,
      message: 'Hoje estou feliz!',
      extraMessage:
          'Você escolheu o humor Feliz. Que bom ver essa energia positiva!',
      size: 220,
      borderRadius: 110,
    ),
    Mood(
      name: 'Triste',
      color: Colors.blueGrey,
      icon: Icons.water_drop,
      message: 'Um dia mais triste.',
      extraMessage:
          'Você escolheu o humor Triste. Tudo bem não estar bem o tempo todo.',
      size: 180,
      borderRadius: 24,
    ),
    Mood(
      name: 'Animado',
      color: Colors.deepOrange,
      icon: Icons.bolt,
      message: 'Energia total!',
      extraMessage:
          'Você escolheu o humor Animado. Bora aproveitar essa disposição!',
      size: 240,
      borderRadius: 60,
    ),
    Mood(
      name: 'Calmo',
      color: Colors.lightBlue,
      icon: Icons.cloud,
      message: 'Momento de tranquilidade.',
      extraMessage:
          'Você escolheu o humor Calmo. Respire fundo e aproveite a paz.',
      size: 200,
      borderRadius: 100,
    ),
  ];

  int? selectedIndex;
  bool showMessage = false;

  void selecionarHumor(int index) {
    setState(() {
      selectedIndex = index;
      showMessage = false;
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          showMessage = true;
        });
      }
    });
  }

  Widget construirCena(Mood mood) {
    switch (mood.name) {
      case 'Feliz':
        return _cenaFeliz();
      case 'Triste':
        return _cenaTriste();
      case 'Animado':
        return _cenaAnimado();
      case 'Calmo':
        return _cenaCalmo();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _cenaFeliz() {
    return Stack(
      alignment: Alignment.center,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.5, end: 1.0),
          duration: const Duration(seconds: 1),
          curve: Curves.easeOutBack,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: const Icon(Icons.wb_sunny, size: 70, color: Colors.orangeAccent),
            );
          },
        ),
        Positioned(
          top: 10,
          left: 30,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 900),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: const Icon(Icons.star, size: 20, color: Colors.yellow),
              );
            },
          ),
        ),
        Positioned(
          bottom: 10,
          right: 30,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1200),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: const Icon(Icons.star, size: 16, color: Colors.yellowAccent),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _cenaTriste() {
    return SizedBox(
      height: 100,
      width: 160,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          const Icon(Icons.cloud, size: 60, color: Colors.blueGrey),
          Positioned(
            top: 55,
            left: 40,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 20.0),
              duration: const Duration(seconds: 1),
              curve: Curves.easeIn,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: const Icon(Icons.water_drop, size: 18, color: Colors.blue),
                );
              },
            ),
          ),
          Positioned(
            top: 55,
            right: 40,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 26.0),
              duration: const Duration(milliseconds: 1300),
              curve: Curves.easeIn,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: const Icon(Icons.water_drop, size: 14, color: Colors.lightBlue),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _cenaAnimado() {
    return Stack(
      alignment: Alignment.center,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 700),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: const Icon(Icons.bolt, size: 70, color: Colors.deepOrange),
            );
          },
        ),
        Positioned(
          top: 5,
          right: 20,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 900),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.rotate(
                  angle: value * pi,
                  child: const Icon(Icons.auto_awesome, size: 22, color: Colors.orangeAccent),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _cenaCalmo() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: -20.0, end: 20.0),
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(value, 0),
          child: const Icon(Icons.cloud, size: 60, color: Colors.lightBlueAccent),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final mood = selectedIndex != null ? moods[selectedIndex!] : null;

    return Scaffold(
      backgroundColor: mood?.color.withOpacity(0.1) ?? Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text(
                'Mood App',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Escolha um humor e veja a tela se transformar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: List.generate(moods.length, (index) {
                  final item = moods[index];
                  final selecionado = selectedIndex == index;
                  return ElevatedButton(
                    onPressed: () => selecionarHumor(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selecionado ? item.color : Colors.grey.shade200,
                      foregroundColor: selecionado ? Colors.white : Colors.black87,
                    ),
                    child: Text(item.name),
                  );
                }),
              ),
              const SizedBox(height: 32),
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                width: mood?.size ?? 160,
                height: mood?.size ?? 160,
                decoration: BoxDecoration(
                  color: mood?.color ?? Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(mood?.borderRadius ?? 20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      mood?.icon ?? Icons.emoji_emotions_outlined,
                      size: 48,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        mood?.message ?? 'Selecione um humor',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 110,
                child: mood == null
                    ? const SizedBox.shrink()
                    : AnimatedOpacity(
                        opacity: showMessage ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 600),
                        child: construirCena(mood),
                      ),
              ),
              const SizedBox(height: 16),
              AnimatedOpacity(
                opacity: showMessage ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 600),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    mood?.extraMessage ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
