import 'dart:io';

/// Owns the private copies of source media referenced by editor projects.
class ProjectMediaStore {
  const ProjectMediaStore();

  Future<File?> copyIntoProject({
    required String projectId,
    required File source,
    required String originalName,
    required Directory rootDirectory,
  }) async {
    if (!_isSafeProjectId(projectId) || !await source.exists()) return null;

    final projectDirectory = Directory('${rootDirectory.path}/$projectId');
    await projectDirectory.create(recursive: true);

    final safeName = originalName
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]+'), '_')
        .replaceAll(RegExp(r'^\.+'), '');
    final filename = safeName.isEmpty ? 'media' : safeName;
    final dot = filename.lastIndexOf('.');
    final extension = dot > 0 ? filename.substring(dot) : '';
    final stem = dot > 0 ? filename.substring(0, dot) : filename;
    final stamp = DateTime.now().microsecondsSinceEpoch;
    var destination = File('${projectDirectory.path}/${stem}_$stamp$extension');
    var suffix = 0;
    while (await destination.exists()) {
      suffix++;
      destination = File(
        '${projectDirectory.path}/${stem}_${stamp}_$suffix$extension',
      );
    }

    try {
      return await source.copy(destination.path);
    } on FileSystemException {
      if (await destination.exists()) await destination.delete();
      return null;
    }
  }

  Future<void> deleteProjectMedia({
    required String projectId,
    required Directory rootDirectory,
  }) async {
    if (!_isSafeProjectId(projectId)) {
      throw ArgumentError.value(projectId, 'projectId', 'Invalid project ID.');
    }
    final directory = Directory('${rootDirectory.path}/$projectId');
    if (await directory.exists()) await directory.delete(recursive: true);
  }

  bool _isSafeProjectId(String value) =>
      value.isNotEmpty && RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value);
}
