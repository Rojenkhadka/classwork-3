import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<_Student> _students = [
    const _Student(
      name: 'Aarav Sharma',
      id: 'ST-001',
      course: 'Computer Science',
    ),
    const _Student(
      name: 'Maya Thapa',
      id: 'ST-002',
      course: 'Information Technology',
    ),
    const _Student(
      name: 'Suman Rai',
      id: 'ST-003',
      course: 'Software Engineering',
    ),
  ];

  Future<void> _confirmDelete(_Student student) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text('Are you sure you want to delete ${student.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && mounted) {
      setState(() => _students.remove(student));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${student.name} deleted')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student details'),
        leading: widget.onBack == null
            ? null
            : IconButton(
                tooltip: 'Back to dashboard',
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back),
              ),
      ),
      body: _students.isEmpty
          ? const Center(child: Text('No students to display.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _students.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(student.name.substring(0, 1)),
                    ),
                    title: Text(student.name),
                    subtitle: Text('${student.id} · ${student.course}'),
                    trailing: IconButton(
                      tooltip: 'Delete ${student.name}',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _confirmDelete(student),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Student {
  const _Student({required this.name, required this.id, required this.course});

  final String name;
  final String id;
  final String course;
}
