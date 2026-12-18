import 'package:material_ui/material_ui.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map(
            (data) {
              final isCorrectAnswer =
                  data['user_answer'] == data['correct_answer'];
              final itemIndex = (data['question_index'] as int) + 1;

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 15, 28, 48),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCorrectAnswer
                        ? const Color.fromARGB(255, 52, 211, 153)
                        : const Color.fromARGB(255, 248, 113, 113),
                    width: 1,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isCorrectAnswer
                            ? const Color.fromARGB(255, 52, 211, 153)
                            : const Color.fromARGB(255, 248, 113, 113),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        itemIndex.toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 10, 20, 35),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data['question'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Vaša odpoveď: ${data['user_answer']}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isCorrectAnswer
                                  ? const Color.fromARGB(255, 167, 243, 208)
                                  : const Color.fromARGB(255, 254, 202, 202),
                            ),
                          ),
                          if (!isCorrectAnswer)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                'Správna odpoveď: ${data['correct_answer']}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromARGB(255, 186, 230, 253),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
