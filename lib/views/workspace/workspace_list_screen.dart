import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/workspace_viewmodel.dart';
import '../../models/workspace_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';

class WorkspaceListScreen extends ConsumerWidget {
  const WorkspaceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(workspaceViewModelProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        title: 'Workspaces',
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Handle create workspace
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade900,
              Colors.indigo.shade900,
              Colors.deepPurple.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : viewModel.workspaces.isEmpty
                  ? const Center(child: Text('No workspaces found', style: TextStyle(color: Colors.white)))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: viewModel.workspaces.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final workspace = viewModel.workspaces[index];
                        return _WorkspaceCard(workspace: workspace);
                      },
                    ),
        ),
      ),
    );
  }
}

class _WorkspaceCard extends StatelessWidget {
  final WorkspaceModel workspace;

  const _WorkspaceCard({required this.workspace});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {
        // Navigate to workspace detail
      },
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          backgroundColor: Colors.white.withOpacity(0.2),
          child: Text(
            workspace.name[0].toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        title: Text(
          workspace.name,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        subtitle: Text(
          '${workspace.memberCount} members',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white70),
      ),
    );
  }
}
