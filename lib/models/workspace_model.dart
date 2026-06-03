class WorkspaceModel {
  final String id;
  final String name;
  final String? imageUrl;
  final int memberCount;

  WorkspaceModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.memberCount = 0,
  });
}
