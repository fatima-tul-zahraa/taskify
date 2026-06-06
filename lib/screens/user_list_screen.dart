import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../widgets/loading_widget.dart';

/// Demonstrates JSONPlaceholder REST API integration via FutureBuilder.
class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  late Future<List<PostModel>> _future;
  final _api = ApiService();

  @override
  void initState() {
    super.initState();
    _future = _api.fetchPosts();
  }

  Future<void> _refresh() async {
    setState(() => _future = _api.fetchPosts());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts (JSONPlaceholder)')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<PostModel>>(
          future: _future,
          builder: (_, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const LoadingWidget(message: 'Fetching posts...');
            }
            if (snap.hasError) {
              return Center(child: Text('Error: ${snap.error}'));
            }
            final posts = snap.data ?? [];
            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: posts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final p = posts[i];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${p.id}')),
                    title: Text(p.title,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(p.body,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
