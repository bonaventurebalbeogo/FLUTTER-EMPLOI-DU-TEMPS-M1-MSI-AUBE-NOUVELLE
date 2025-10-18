import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/schedule.dart';
import '../models/course.dart';
import '../models/teacher.dart';
import 'package:intl/intl.dart';

class ScheduleScreen extends StatefulWidget {
  static const String routeName = '/schedule';

  const ScheduleScreen({super.key});
  @override
  _ScheduleScreenState createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final db = DatabaseHelper.instance;
  List<Schedule> schedules = [];
  Map<int, Course> courseMap = {};
  Map<int, Teacher> teacherMap = {};
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final s = await db.getAllSchedules();
    final cList = await db.getAllCourses();
    final tList = await db.getAllTeachers();
    setState(() {
      schedules = s;
      courseMap = { for (var c in cList) c.id!: c };
      teacherMap = { for (var t in tList) t.id!: t };
    });
  }

  List<Schedule> _schedulesForDate(DateTime date) {
    final key = DateFormat('yyyy-MM-dd').format(date);
    return schedules.where((s) => s.date == key).toList();
  }

  @override
  Widget build(BuildContext context) {
    final forDate = _schedulesForDate(selectedDate);
    return Scaffold(
      appBar: AppBar(title: const Text('Emploi du temps')),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.chevron_left), onPressed: () { setState(() => selectedDate = selectedDate.subtract(const Duration(days:1))); }),
                Expanded(child: Center(child: Text(DateFormat('EEEE dd MMM yyyy').format(selectedDate)))),
                IconButton(icon: const Icon(Icons.chevron_right), onPressed: () { setState(() => selectedDate = selectedDate.add(const Duration(days:1))); }),
              ],
            ),
          ),
          Expanded(
            child: forDate.isEmpty
                ? const Center(child: Text('Aucun cours pour cette date'))
                : ListView.builder(
                    itemCount: forDate.length,
                    itemBuilder: (_, i) {
                      final s = forDate[i];
                      final course = courseMap[s.courseId];
                      final teacher = (course != null) ? teacherMap[course.teacherId] : null;
                      return Card(
                        child: ListTile(
                          title: Text(course?.name ?? 'Cours #${s.courseId}'),
                          subtitle: Text('${s.startTime} - ${s.endTime} • Salle ${s.room}\nEnseignant: ${teacher != null ? '${teacher.firstName} ${teacher.lastName}' : '-'}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}