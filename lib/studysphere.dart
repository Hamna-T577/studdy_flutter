import 'package:flutter/material.dart';
import 'package:studdy/add_group.dart';
import 'package:studdy/view_grp.dart';

class StudySphere extends StatelessWidget {
  const StudySphere({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StudySphere'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.groups,
              size: 90,
              color: Colors.indigo,
            ),
            const SizedBox(height: 15),
            const Text(
              'StudySphere',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Learn together. Grow together!',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 35),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.group_add,
                  color: Colors.indigo,
                  size: 35,
                ),
                title: const Text('Create Study Group'),
                subtitle: const Text('Create a group with your friends'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => add_group(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.people,
                  color: Colors.green,
                  size: 35,
                ),
                title: const Text('My Study Groups'),
                subtitle: const Text('View and participate in groups'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => view_grp(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}