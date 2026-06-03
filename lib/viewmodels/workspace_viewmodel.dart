import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/workspace_model.dart';

final workspaceViewModelProvider = ChangeNotifierProvider((ref) => WorkspaceViewModel());

class WorkspaceViewModel extends ChangeNotifier {
  final List<WorkspaceModel> _workspaces = [
    WorkspaceModel(id: '1', name: 'Design Team', memberCount: 12),
    WorkspaceModel(id: '2', name: 'Development', memberCount: 25),
    WorkspaceModel(id: '3', name: 'Marketing', memberCount: 8),
    WorkspaceModel(id: '4', name: 'General', memberCount: 50),
  ];

  List<WorkspaceModel> get workspaces => _workspaces;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchWorkspaces() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }
}
