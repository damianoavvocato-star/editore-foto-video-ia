import 'dart:convert';

enum MediaKind { video, image, audio, text }

/// Animatable clip properties stored in project-local timeline time.
enum KeyframeProperty { positionX, positionY, scale, rotation, opacity }

const int _maxTimelineMs = (1 << 31) - 1;

int _readIntField(
  Map<String, dynamic> json,
  String key, {
  required int fallback,
  required int min,
  required int max,
}) {
  final raw = json[key];
  if (raw == null) return fallback;
  if (raw is! int || raw < min || raw > max) {
    throw FormatException('Valore intero non valido: $key');
  }
  return raw;
}

double _readDoubleField(
  Map<String, dynamic> json,
  String key, {
  required double fallback,
  required double min,
  required double max,
}) {
  final raw = json[key];
  if (raw == null) return fallback;
  if (raw is! num ||
      !raw.toDouble().isFinite ||
      raw.toDouble() < min ||
      raw.toDouble() > max) {
    throw FormatException('Valore numerico non valido: $key');
  }
  return raw.toDouble();
}

String _readRequiredString(Map<String, dynamic> json, String key) {
  final raw = json[key];
  if (raw is! String || raw.trim().isEmpty) {
    throw FormatException('Testo obbligatorio non valido: $key');
  }
  return raw;
}

class EditorKeyframe {
  const EditorKeyframe({
    required this.timeMs,
    required this.property,
    required this.value,
  }) : assert(timeMs >= 0);

  final int timeMs;
  final KeyframeProperty property;
  final double value;

  Map<String, Object?> toJson() => {
        'timeMs': timeMs,
        'property': property.name,
        'value': value,
      };

  factory EditorKeyframe.fromJson(Map<String, dynamic> json) {
    final propertyName = json['property'];
    final property = KeyframeProperty.values.where(
      (candidate) => candidate.name == propertyName,
    );
    final rawValue = json['value'];
    final rawTime = json['timeMs'];
    if (property.isEmpty || rawTime is! int || rawTime < 0 ||
        rawValue is! num || !rawValue.toDouble().isFinite) {
      throw const FormatException('Fotogramma chiave non valido.');
    }
    return EditorKeyframe(
      timeMs: rawTime,
      property: property.first,
      value: rawValue.toDouble(),
    );
  }
}

MediaKind _mediaKindFromJson(Object? value) {
  for (final kind in MediaKind.values) {
    if (kind.name == value) return kind;
  }
  throw FormatException('Tipo di contenuto multimediale non supportato: $value');
}

/// Per-clip color controls persisted with the editable project.
class ClipColorGrade {
  const ClipColorGrade({
    this.exposure = 0,
    this.contrast = 1,
    this.saturation = 1,
    this.temperature = 0,
    this.tint = 0,
    this.highlights = 0,
    this.shadows = 0,
  });

  final double exposure;
  final double contrast;
  final double saturation;
  final double temperature;
  final double tint;
  final double highlights;
  final double shadows;

  Map<String, Object?> toJson() => {
        'exposure': exposure,
        'contrast': contrast,
        'saturation': saturation,
        'temperature': temperature,
        'tint': tint,
        'highlights': highlights,
        'shadows': shadows,
      };

  factory ClipColorGrade.fromJson(Map<String, dynamic> json) {
    double read(String key, double fallback, double min, double max) {
      final raw = json[key];
      if (raw == null) return fallback;
      if (raw is! num || !raw.toDouble().isFinite ||
          raw.toDouble() < min || raw.toDouble() > max) {
        throw FormatException('Valore colore non valido: $key');
      }
      return raw.toDouble();
    }

    return ClipColorGrade(
      exposure: read('exposure', 0, -5, 5),
      contrast: read('contrast', 1, 0, 2),
      saturation: read('saturation', 1, 0, 2),
      temperature: read('temperature', 0, -100, 100),
      tint: read('tint', 0, -100, 100),
      highlights: read('highlights', 0, -1, 1),
      shadows: read('shadows', 0, -1, 1),
    );
  }
}

class EditorClip {
  const EditorClip({
    required this.id,
    required this.source,
    required this.kind,
    required this.startMs,
    required this.durationMs,
    this.sourceStartMs = 0,
    this.title = '',
    this.speed = 1,
    this.transitionAfterMs = 0,
    this.transitionAfter = 'fade',
    this.keyframes = const [],
    this.colorGrade = const ClipColorGrade(),
  });

  final String id;
  final String source;
  final MediaKind kind;
  final int startMs;
  final int durationMs;
  /// Offset within the original source file, distinct from timeline startMs.
  final int sourceStartMs;
  final String title;
  final double speed;
  /// Transition applied after this clip when joining the next clip.
  final int transitionAfterMs;
  final String transitionAfter;
  /// Property animation points, expressed relative to this clip's start.
  final List<EditorKeyframe> keyframes;
  final ClipColorGrade colorGrade;

  int get endMs => startMs + durationMs;

  EditorClip copyWith({
    String? source,
    int? startMs,
    int? durationMs,
    int? sourceStartMs,
    String? title,
    double? speed,
    int? transitionAfterMs,
    String? transitionAfter,
    List<EditorKeyframe>? keyframes,
    ClipColorGrade? colorGrade,
  }) =>
      EditorClip(
        id: id,
        source: source ?? this.source,
        kind: kind,
        startMs: startMs ?? this.startMs,
        durationMs: durationMs ?? this.durationMs,
        sourceStartMs: sourceStartMs ?? this.sourceStartMs,
        title: title ?? this.title,
        speed: speed ?? this.speed,
        transitionAfterMs: transitionAfterMs ?? this.transitionAfterMs,
        transitionAfter: transitionAfter ?? this.transitionAfter,
        keyframes: keyframes ?? this.keyframes,
        colorGrade: colorGrade ?? this.colorGrade,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'source': source,
        'kind': kind.name,
        'startMs': startMs,
        'durationMs': durationMs,
        'sourceStartMs': sourceStartMs,
        'title': title,
        'speed': speed,
        'transitionAfterMs': transitionAfterMs,
        'transitionAfter': transitionAfter,
        'keyframes': keyframes.map((keyframe) => keyframe.toJson()).toList(),
        'colorGrade': colorGrade.toJson(),
      };

  factory EditorClip.fromJson(Map<String, dynamic> json) {
    final startMs = _readIntField(
      json, 'startMs', fallback: 0, min: 0, max: _maxTimelineMs,
    );
    final durationMs = _readIntField(
      json, 'durationMs', fallback: 3000, min: 1, max: _maxTimelineMs,
    );
    if (startMs > _maxTimelineMs - durationMs) {
      throw const FormatException('La clip supera la durata massima della timeline.');
    }
    final sourceStartMs = _readIntField(
      json, 'sourceStartMs', fallback: 0, min: 0, max: _maxTimelineMs,
    );
    final speed = _readDoubleField(
      json, 'speed', fallback: 1, min: 0.25, max: 4,
    );
    final transitionAfterMs = _readIntField(
      json, 'transitionAfterMs', fallback: 0, min: 0, max: 10000,
    );
    final transitionAfter = json['transitionAfter'] ?? 'fade';
    const allowedTransitions = {
      'fade', 'wipeleft', 'wiperight', 'slideleft', 'slideright',
      'circleopen', 'circleclose', 'dissolve',
    };
    if (transitionAfter is! String ||
        !allowedTransitions.contains(transitionAfter)) {
      throw const FormatException('Transizione clip non supportata.');
    }

    final rawKeyframes = json['keyframes'];
    if (rawKeyframes != null && rawKeyframes is! List) {
      throw const FormatException('Elenco keyframe non valido.');
    }
    final keyframes = (rawKeyframes as List<dynamic>? ?? [])
        .map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Keyframe non valido.');
          }
          final keyframe = EditorKeyframe.fromJson(item);
          if (keyframe.timeMs > durationMs) {
            throw const FormatException('Keyframe oltre la durata della clip.');
          }
          return keyframe;
        })
        .toList();

    final rawColorGrade = json['colorGrade'];
    if (rawColorGrade != null && rawColorGrade is! Map<String, dynamic>) {
      throw const FormatException('Impostazioni colore non valide.');
    }

    return EditorClip(
      id: _readRequiredString(json, 'id'),
      source: _readRequiredString(json, 'source'),
      kind: _mediaKindFromJson(json['kind']),
      startMs: startMs,
      durationMs: durationMs,
      sourceStartMs: sourceStartMs,
      title: json['title'] as String? ?? '',
      speed: speed,
      transitionAfterMs: transitionAfterMs,
      transitionAfter: transitionAfter,
      keyframes: keyframes,
      colorGrade: rawColorGrade == null
          ? const ClipColorGrade()
          : ClipColorGrade.fromJson(rawColorGrade),
    );
  }
}

class EditorTrack {
  const EditorTrack({
    required this.id,
    required this.name,
    required this.kind,
    this.clips = const [],
    this.muted = false,
    this.locked = false,
  });

  final String id;
  final String name;
  final MediaKind kind;
  final List<EditorClip> clips;
  final bool muted;
  final bool locked;

  EditorTrack copyWith({
    List<EditorClip>? clips,
    bool? muted,
    bool? locked,
  }) =>
      EditorTrack(
        id: id,
        name: name,
        kind: kind,
        clips: clips ?? this.clips,
        muted: muted ?? this.muted,
        locked: locked ?? this.locked,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'kind': kind.name,
        'muted': muted,
        'locked': locked,
        'clips': clips.map((clip) => clip.toJson()).toList(),
      };

  factory EditorTrack.fromJson(Map<String, dynamic> json) {
    final rawClips = json['clips'];
    if (rawClips != null && rawClips is! List) {
      throw const FormatException('Elenco clip non valido.');
    }
    final clips = (rawClips as List<dynamic>? ?? [])
        .map((clip) {
          if (clip is! Map<String, dynamic>) {
            throw const FormatException('Clip non valida.');
          }
          return EditorClip.fromJson(clip);
        })
        .toList();
    final muted = json['muted'] ?? false;
    final locked = json['locked'] ?? false;
    if (muted is! bool || locked is! bool) {
      throw const FormatException('Stato traccia non valido.');
    }
    return EditorTrack(
      id: _readRequiredString(json, 'id'),
      name: _readRequiredString(json, 'name'),
      kind: _mediaKindFromJson(json['kind']),
      muted: muted,
      locked: locked,
      clips: clips,
    );
  }
}

class EditorProject {
  const EditorProject({
    required this.id,
    required this.name,
    this.width = 1080,
    this.height = 1920,
    this.fps = 30,
    this.tracks = const [],
  });

  final String id;
  final String name;
  final int width;
  final int height;
  final int fps;
  final List<EditorTrack> tracks;

  EditorProject copyWith({
    String? id,
    String? name,
    int? width,
    int? height,
    int? fps,
    List<EditorTrack>? tracks,
  }) =>
      EditorProject(
        id: id ?? this.id,
        name: name ?? this.name,
        width: width ?? this.width,
        height: height ?? this.height,
        fps: fps ?? this.fps,
        tracks: tracks ?? this.tracks,
      );

  Map<String, Object?> toJson() => {
        'schemaVersion': 1,
        'id': id,
        'name': name,
        'width': width,
        'height': height,
        'fps': fps,
        'tracks': tracks.map((track) => track.toJson()).toList(),
      };

  String encode() => const JsonEncoder.withIndent('  ').convert(toJson());

  factory EditorProject.fromJson(Map<String, dynamic> json) {
    // Files without a version are legacy v1 projects. Never silently open a
    // future schema with fields or semantics this editor may not understand.
    final schemaVersion = json['schemaVersion'] ?? 1;
    if (schemaVersion is! int || schemaVersion != 1) {
      throw FormatException('Versione progetto non supportata: $schemaVersion');
    }
    final width = _readIntField(
      json, 'width', fallback: 1080, min: 1, max: 16384,
    );
    final height = _readIntField(
      json, 'height', fallback: 1920, min: 1, max: 16384,
    );
    final fps = _readIntField(
      json, 'fps', fallback: 30, min: 1, max: 120,
    );
    final rawTracks = json['tracks'];
    if (rawTracks != null && rawTracks is! List) {
      throw const FormatException('Elenco tracce non valido.');
    }
    final tracks = (rawTracks as List<dynamic>? ?? [])
        .map((track) {
          if (track is! Map<String, dynamic>) {
            throw const FormatException('Traccia non valida.');
          }
          return EditorTrack.fromJson(track);
        })
        .toList();
    final trackIds = tracks.map((track) => track.id).toSet();
    if (trackIds.length != tracks.length) {
      throw const FormatException('Gli identificativi delle tracce devono essere univoci.');
    }
    final clipIds = tracks.expand((track) => track.clips)
        .map((clip) => clip.id).toList();
    if (clipIds.toSet().length != clipIds.length) {
      throw const FormatException('Gli identificativi delle clip devono essere univoci.');
    }
    return EditorProject(
      id: _readRequiredString(json, 'id'),
      name: _readRequiredString(json, 'name'),
      width: width,
      height: height,
      fps: fps,
      tracks: tracks,
    );
  }
}
