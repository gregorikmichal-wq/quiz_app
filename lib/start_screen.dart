import 'package:material_ui/material_ui.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.cyanAccent.withValues(alpha: 0.15),
              border: Border.all(
                color: Colors.cyanAccent.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.science_rounded,
              size: 100,
              color: Colors.cyanAccent,
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Fyzikálny Kvíz',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Otestujte svoje znalosti zo stredoškolskej fyziky!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color.fromARGB(255, 203, 213, 225),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 35),
          OutlinedButton.icon(
            onPressed: startQuiz,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.cyanAccent, width: 1.8),
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 14,
              ),
              backgroundColor: Colors.cyan.withValues(alpha: 0.1),
            ),
            icon: const Icon(Icons.play_arrow_rounded, color: Colors.cyanAccent),
            label: const Text(
              'Spustiť Kvíz',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
