import 'package:flutter/material.dart';

class Ayah extends StatelessWidget {
  final int verseNumber;
  final String verseArabic;
  final String verseEnglish;

  const Ayah({
    super.key,
    required this.verseNumber,
    required this.verseArabic,
    required this.verseEnglish,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [


            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                shape: BoxShape.circle,
              ),
              child: Text(
                verseNumber.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 14),

            Text(
              verseArabic,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontFamily: 'Amiri',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),


            Text(
              verseEnglish,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
