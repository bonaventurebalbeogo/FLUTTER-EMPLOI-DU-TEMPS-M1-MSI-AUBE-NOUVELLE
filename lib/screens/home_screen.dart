import 'package:flutter/material.dart';
import '../models/user.dart';
import 'course_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';

  final List<Map<String, dynamic>> cours = [
    {
      'titre': 'Programmation Mobile',
      'enseignant': 'Compaoré Moctar',
      'horaires': [
        'Lundi, 22/09/2025  18H-21H  Salle 21B Annexe',
        'Mardi, 23/09/2025  18H-21H  Salle 21B Annexe',
        'Mercredi, 24/09/2025  18H-21H  Salle 21B Annexe',
        'Lundi, 29/09/2025  18H-21H  Salle 21B Annexe',
        'Mardi, 30/09/2025  18H-21H  Salle 21B Annexe',
        'Mercredi, 01/10/2025  18H-21H  Salle 21B Annexe',
      ],
    },
    {
      'titre': 'Entrepôt de données',
      'enseignant': 'M. TOPAN Zackaria',
      'horaires': [
        'Jeudi, 25/09/2025  18H-21H  Salle 21B Annexe',
        'Vendredi, 26/09/2025  18H-21H  Salle 21B Annexe',
        'Samedi, 27/09/2025  18H-21H  Salle 21B Annexe',
        'Jeudi, 02/10/2025  18H-21H  Salle 21B Annexe',
        'Vendredi, 03/10/2025  18H-21H  Salle 21B Annexe',
        'Samedi, 04/10/2025  18H-21H  Salle 21B Annexe',
      ],
    },
  ];

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)!.settings.arguments as User?;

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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Column(
                      children: [
                        Text(
                          'Mon emploi du temps',
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Mon programme à la portée de main !',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  for (var c in cours)
                    Card(
                      elevation: 0,
                      color: const Color(0xFFF8F6FB),
                      margin: const EdgeInsets.only(bottom: 20),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Cours: ${c['titre']}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: Colors.black87,
                                        ),
                                        softWrap: false,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Enseignant: ${c['enseignant']}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CourseDetailScreen(courseData: c),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF6C30EB),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    child: const Text(
                                      'voir +',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 13),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (int i = 0; i < c['horaires'].length; i++)
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 6),
                                    padding: const EdgeInsets.all(8),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: i % 2 == 0
                                          ? const Color(0xFFD9C8F3)
                                          : Colors.grey[300],
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      c['horaires'][i],
                                      style: const TextStyle(
                                          color: Colors.black87, fontSize: 13),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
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
