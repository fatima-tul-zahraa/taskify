import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/auth_provider.dart';
import '../providers/task_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/task_tile.dart';

/// TaskScreen — list + add/edit/delete/complete tasks.
class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  void _showTaskDialog(BuildContext context, {TaskModel? existing}) {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(existing == null ? 'Add Task' : 'Edit Task'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Title required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              final uid = context.read<AuthProvider>().user!.uid;
              final tp = context.read<TaskProvider>();
              if (existing == null) {
                await tp.addTask(uid, titleCtrl.text.trim(),
                    descCtrl.text.trim());
              } else {
                await tp.updateTask(
                  uid,
                  existing.copyWith(
                    title: titleCtrl.text.trim(),
                    description: descCtrl.text.trim(),
                  ),
                );
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(existing == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tp = context.watch<TaskProvider>();
    final uid = context.watch<AuthProvider>().user?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
      ),
      body: Column(
        children: [
          // Summary header
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF22D3EE)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('Total', tp.tasks.length),
                _stat('Pending', tp.pendingCount),
                _stat('Done', tp.completedCount),
              ],
            ),
          ),
          Expanded(
            child: tp.isLoading
                ? const LoadingWidget(message: 'Loading tasks...')
                : tp.tasks.isEmpty
                    ? const Center(
                        child: Text('No tasks yet — tap + to add one.'),
                      )
                    : ListView.builder(
                        itemCount: tp.tasks.length,
                        itemBuilder: (_, i) {
                          final t = tp.tasks[i];
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: TaskTile(
                              key: ValueKey(t.id),
                              task: t,
                              onToggle: () =>
                                  tp.toggleComplete(uid!, t),
                              onEdit: () =>
                                  _showTaskDialog(context, existing: t),
                              onDelete: () => tp.deleteTask(uid!, t.id),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTaskDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }

  Widget _stat(String label, int value) => Column(
        children: [
          Text('$value',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white70)),
        ],
      );
}
