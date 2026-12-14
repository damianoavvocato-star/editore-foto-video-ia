import 'package:flutter_test/flutter_test.dart';
import 'package:editore_foto_video_ia/models/editor_project.dart';

void main() {
  test('unknown clip media kind is rejected instead of becoming a video', () {
    expect(
      () => EditorClip.fromJson({
        'id': 'clip-1',
        'source': '/media/unknown.bin',
        'kind': 'document',
        'startMs': 0,
        'durationMs': 1000,
      }),
      throwsFormatException,
    );
  });

  test('unknown track media kind is rejected', () {
    expect(
      () => EditorTrack.fromJson({
        'id': 'track-1',
        'name': 'Unsupported',
        'kind': 'subtitle',
      }),
      throwsFormatException,
    );
  });

  test('known media kinds still round-trip', () {
    for (final kind in MediaKind.values) {
      final clip = EditorClip(
        id: 'clip-${kind.name}',
        source: '/media/${kind.name}',
        kind: kind,
        startMs: 0,
        durationMs: 1000,
      );
      expect(EditorClip.fromJson(clip.toJson()).kind, kind);
    }
  });

  test('future project schema versions are rejected explicitly', () {
    expect(
      () => EditorProject.fromJson({
        'schemaVersion': 2,
        'id': 'future',
        'name': 'Future project',
      }),
      throwsFormatException,
    );
  });

  test('legacy projects without schema version remain readable', () {
    final project = EditorProject.fromJson({
      'id': 'legacy',
      'name': 'Legacy project',
    });
    expect(project.id, 'legacy');
    expect(project.fps, 30);
  });

  test('clip timing, source offset and speed must stay in supported ranges', () {
    final base = <String, dynamic>{
      'id': 'clip-1',
      'source': '/media/clip.mp4',
      'kind': 'video',
      'startMs': 0,
      'durationMs': 1000,
    };
    for (final invalid in [
      {...base, 'startMs': -1},
      {...base, 'durationMs': 0},
      {...base, 'sourceStartMs': -1},
      {...base, 'speed': 0},
      {...base, 'speed': 4.01},
      {...base, 'transitionAfterMs': 10001},
      {...base, 'transitionAfter': 'unknown-filter'},
    ]) {
      expect(
        () => EditorClip.fromJson(invalid),
        throwsFormatException,
      );
    }
  });

  test('clip end cannot overflow the supported timeline range', () {
    expect(
      () => EditorClip.fromJson({
        'id': 'clip-overflow',
        'source': '/media/clip.mp4',
        'kind': 'video',
        'startMs': (1 << 31) - 100,
        'durationMs': 200,
      }),
      throwsFormatException,
    );
  });

  test('keyframes cannot be positioned after the clip duration', () {
    expect(
      () => EditorClip.fromJson({
        'id': 'clip-keyframe',
        'source': '/media/clip.mp4',
        'kind': 'video',
        'startMs': 0,
        'durationMs': 1000,
        'keyframes': [
          {'timeMs': 1001, 'property': 'opacity', 'value': 0.5},
        ],
      }),
      throwsFormatException,
    );
  });

  test('project dimensions and frame rate are validated', () {
    for (final invalid in [
      {'id': 'bad-width', 'name': 'Bad', 'width': 0},
      {'id': 'bad-height', 'name': 'Bad', 'height': -1},
      {'id': 'bad-fps', 'name': 'Bad', 'fps': 0},
      {'id': 'bad-fps-high', 'name': 'Bad', 'fps': 121},
    ]) {
      expect(
        () => EditorProject.fromJson(invalid),
        throwsFormatException,
      );
    }
  });

  test('duplicate track and clip IDs are rejected on project restore', () {
    final duplicateTracks = {
      'id': 'project-tracks',
      'name': 'Duplicate tracks',
      'tracks': [
        {'id': 'same-track', 'name': 'Video', 'kind': 'video'},
        {'id': 'same-track', 'name': 'Audio', 'kind': 'audio'},
      ],
    };
    expect(
      () => EditorProject.fromJson(duplicateTracks),
      throwsFormatException,
    );

    final duplicateClips = {
      'id': 'project-clips',
      'name': 'Duplicate clips',
      'tracks': [
        {
          'id': 'video-track',
          'name': 'Video',
          'kind': 'video',
          'clips': [
            {
              'id': 'same-clip',
              'source': '/media/one.mp4',
              'kind': 'video',
              'startMs': 0,
              'durationMs': 1000,
            },
          ],
        },
        {
          'id': 'overlay-track',
          'name': 'Overlay',
          'kind': 'image',
          'clips': [
            {
              'id': 'same-clip',
              'source': '/media/two.png',
              'kind': 'image',
              'startMs': 0,
              'durationMs': 1000,
            },
          ],
        },
      ],
    };
    expect(
      () => EditorProject.fromJson(duplicateClips),
      throwsFormatException,
    );
  });

}
