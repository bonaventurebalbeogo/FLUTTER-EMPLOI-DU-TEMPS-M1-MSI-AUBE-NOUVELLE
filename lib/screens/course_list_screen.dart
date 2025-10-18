import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/course.dart';
import '../widgets/course_card.dart';
import 'course_detail_screen.dart';
import '../models/teacher.dart';

class CourseListScreen extends StatefulWidget {
  static const String routeName = '/courses';

  const CourseListScreen({super.key});
  @override
  _CourseListScreenState createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  final db = DatabaseHelper.instance;
  List<Course> _courses = [];
  Map<int, Teacher> _teachers = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final courses = await db.getAllCourses();
    final teachers = await db.getAllTeachers();
    final map = { for (var t in teachers) t.id!: t };
    setState(() {
      _courses = courses;
      _teachers = map;
    });
  }

  void _openCourse(Course c) {
    Navigator.pushNamed(context, CourseDetailScreen.routeName, arguments: c).then((_) => _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cours'),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView.builder(
          itemCount: _courses.length,
          itemBuilder: (ctx, i) {
            final c = _courses[i];
            final teacher = _teachers[c.teacherId];
            return CourseCard(
              course: c,
              onTap: () => _openCourse(c),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCourseDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddCourseDialog() {
    final nameCtl = TextEditingController();
    final descCtl = TextEditingController();
    int selectedTeacherId = _teachers.keys.isNotEmpty ? _teachers.keys.first : 0;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ajouter un cours'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameCtl, decoration: const InputDecoration(labelText: 'Nom')),
              TextField(controller: descCtl, decoration: const InputDecoration(labelText: 'Description')),
              if (_teachers.isNotEmpty)
                StatefulBuilder(builder: (ctx, setStateSB) {
                  return DropdownButton<int>(
                    value: selectedTeacherId,
                    items: _teachers.keys.map((k) {
                      final t = _teachers[k]!;
                      return DropdownMenuItem(value: k, child: Text('${t.firstName} ${t.lastName}'));
                    }).toList(),
                    onChanged: (v) => setStateSB(() => selectedTeacherId = v ?? selectedTeacherId),
                  );
                }),
              if (_teachers.isEmpty) const Text('Aucun enseignant trouvé. Ajouter un enseignant via la DB.'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () async {
              if (nameCtl.text.trim().isEmpty) return;
              if (_teachers.isEmpty) return;
              final course = Course(name: nameCtl.text.trim(), description: descCtl.text.trim(), teacherId: selectedTeacherId);
              await db.createCourse(course);
              Navigator.pop(context);
              _load();
            },
            child: const Text('Ajouter'),
          )
        ],
      ),
    );
  }
}