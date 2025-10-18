import 'package:flutter/material.dart';

class CourseDetailScreen extends StatelessWidget {
  static const String routeName = '/course-detail';
  
  final Map<String, dynamic> courseData;

  const CourseDetailScreen({
    Key? key,
    required this.courseData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
       
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 130,
            child: Container(
              color: const Color(0xFFD9C8F3),
            ),
          ),
          Positioned(
      top: 5,
      left: 1,
      child: Image.asset(
        'assets/image/logo.png',
        width: 200,
        height: 150,
        fit: BoxFit.contain,
      ),
    ),
 Positioned(
      top: 62,
      right: 20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(6, (_) => Container(
          width: 48,
          height: 3,
          margin: const EdgeInsets.symmetric(vertical: 2),
          color: Colors.black87,
        )),
      ),
    ),
         
          Positioned.fill(
            top: 130, 
            bottom: 40, 
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Mon emploi du temps',
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: Text(
                      'Détails: ${courseData['titre']}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F6FB),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Enseignant: ${courseData['enseignant']}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Téléphone: 70485044',
                          style: TextStyle(fontSize: 13, color: Colors.black87),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'mail: moctar.compaore@gmail.com',
                          style: TextStyle(fontSize: 13, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Contenu :',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Systèmes d\'exploitations mobiles', style: TextStyle(fontSize: 13, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Design des applications mobiles', style: TextStyle(fontSize: 13, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Langage Dart', style: TextStyle(fontSize: 13, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Installation de l\'environnement Flutter', style: TextStyle(fontSize: 13, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Notions de pages en Flutter', style: TextStyle(fontSize: 13, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Projet Flutter', style: TextStyle(fontSize: 13, color: Colors.black87)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 45),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Volume horaire: 20Heures',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 27),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Programmation',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 13),

                  Column(
                    children: [
                      for (int i = 0; i < courseData['horaires'].length; i++)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: i % 2 == 0 ? const Color(0xFFD9C8F3) : Colors.grey[300],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            courseData['horaires'][i],
                            style: const TextStyle(color: Colors.black87, fontSize: 10),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: const Text(
                'auben@2025',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
