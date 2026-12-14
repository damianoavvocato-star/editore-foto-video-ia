import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:editore_foto_video_ia/services/project_media_store.dart';

void main() {
  late Directory temporary;
  late Directory mediaRoot;
  const store = ProjectMediaStore();

  setUp(() async {
    temporary = await Directory.systemTemp.createTemp('project-media-store-');
    mediaRoot = Directory('${temporary.path}/editore_media');
    await mediaRoot.create(recursive: true);
  });

  tearDown(() async {
    if (await temporary.exists()) {
      await temporary.delete(recursive: true);
    }
  });

  test('copies source media into the owning project directory', () async {
    final source = File('${temporary.path}/original video.mp4');
    await source.writeAsString('sample-media');

    final copied = await store.copyIntoProject(
      projectId: 'project_123',
      source: source,
      originalName: 'original video.mp4',
      rootDirectory: mediaRoot,
    );

    expect(copied, isNotNull);
    expect(await copied!.exists(), isTrue);
    expect(copied.path, contains('/project_123/'));
    expect(await copied.readAsString(), 'sample-media');
    expect(copied.path, isNot(contains('original video.mp4')));
  });

  test('rejects unsafe project IDs without copying outside media root', () async {
    final source = File('${temporary.path}/photo.jpg');
    await source.writeAsString('photo');

    final copied = await store.copyIntoProject(
      projectId: '../outside',
      source: source,
      originalName: 'photo.jpg',
      rootDirectory: mediaRoot,
    );

    expect(copied, isNull);
    expect(await Directory('${temporary.path}/outside').exists(), isFalse);
  });

  test('migrates a legacy external file once and keeps its source intact', () async {
    final legacy = Directory('${temporary.path}/legacy')..createSync();
    final source = File('${legacy.path}/old-photo.jpg');
    await source.writeAsString('legacy-photo');

    final migratedPath = await store.migrateLegacySource(
      projectId: 'project_legacy',
      sourcePath: source.path,
      rootDirectory: mediaRoot,
    );
    final repeatedPath = await store.migrateLegacySource(
      projectId: 'project_legacy',
      sourcePath: migratedPath!,
      rootDirectory: mediaRoot,
    );

    expect(migratedPath, isNot(source.path));
    expect(await File(migratedPath).readAsString(), 'legacy-photo');
    expect(await source.exists(), isTrue);
    expect(repeatedPath, migratedPath);
    expect(
      (await Directory('${mediaRoot.path}/project_legacy').list().toList()),
      hasLength(1),
    );
  });

  test('does not migrate a missing legacy source', () async {
    final result = await store.migrateLegacySource(
      projectId: 'project_missing',
      sourcePath: '${temporary.path}/does-not-exist.mp4',
      rootDirectory: mediaRoot,
    );
    expect(result, isNull);
  });

  test('deletes only media owned by the requested project', () async {
    final first = Directory('${mediaRoot.path}/project_a')..createSync();
    final second = Directory('${mediaRoot.path}/project_b')..createSync();
    await File('${first.path}/a.mp4').writeAsString('a');
    await File('${second.path}/b.mp4').writeAsString('b');

    await store.deleteProjectMedia(
      projectId: 'project_a',
      rootDirectory: mediaRoot,
    );

    expect(await first.exists(), isFalse);
    expect(await second.exists(), isTrue);
  });
}
