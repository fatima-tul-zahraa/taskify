import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/task_provider.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final tp = context.watch<TaskProvider>();
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo.shade100,
              child: const Icon(Icons.person,
                  size: 56, color: Colors.indigo),
            ),
            const SizedBox(height: 16),
            Text(user?.displayName ?? 'User',
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            Text(user?.email ?? '',
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const Icon(Icons.checklist),
                title: const Text('Total Tasks'),
                trailing: Text('${tp.tasks.length}'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: const Text('Completed'),
                trailing: Text('${tp.completedCount}'),
              ),
            ),
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.pending_actions, color: Colors.orange),
                title: const Text('Pending'),
                trailing: Text('${tp.pendingCount}'),
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              onPressed: () async {
                await context.read<AuthProvider>().signOut();
                context.read<TaskProvider>().clear();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
