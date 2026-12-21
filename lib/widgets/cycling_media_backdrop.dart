import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../media/media_server_client.dart';
import '../services/device_performance.dart';
import '../utils/media_image_helper.dart';
import 'optimized_media_image.dart';
import 'tv_home_startup.dart';

Future<bool> _defaultLocalFileExists(File file) => file.exists();

typedef BackdropArtworkSample = ({Color tint, Color upperTint, Color lowerTint, double brightness, double chroma});

/// Displays server artwork and rotates through multiple backdrops in order.
///
/// The settled image remains visible until the incoming provider produces a
/// frame. Failed candidates are skipped without flashing an empty frame.
class CyclingMediaBackdrop extends StatefulWidget {
  const CyclingMediaBackdrop({
    super.key,
    required this.mediaKey,
    required this.imagePaths,
    required this.client,
    required this.width,
    required this.height,
    required this.fallbackColor,
    this.fallbackImagePaths = const [],
    this.localArtworkPathResolver,
    this.imageProviderResolver,
    this.allowNetwork = true,
    this.localFileExists = _defaultLocalFileExists,
    this.active = true,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.rotationInterval = const Duration(seconds: 10),
    this.fadeDuration = const Duration(milliseconds: 280),
    this.imageType = ImageType.art,
    this.onArtworkSample,
    this.landscapeOnly = false,
    this.avoidBlankBand = false,
    this.fadePreviousTitle = false,
    this.onArtworkUnavailable,
  });

  final Object? mediaKey;
  final List<String> imagePaths;
  final List<String> fallbackImagePaths;
  final MediaServerClient? client;
  final String? Function(String artworkPath)? localArtworkPathResolver;

  /// Overrides provider construction for deterministic widget tests.
  @visibleForTesting
  final ImageProvider? Function(String artworkPath)? imageProviderResolver;

  /// Overrides local file checks for deterministic widget tests.
  @visibleForTesting
  final Future<bool> Function(File file) localFileExists;
  final bool allowNetwork;
  final bool active;
  final double width;
  final double height;
  final BoxFit fit;
  final Alignment alignment;
  final Color fallbackColor;
  final Duration rotationInterval;
  final Duration fadeDuration;
  final ImageType imageType;

  /// Opts in to a gentle shadow lift and reports the decoded artwork's tones.
  final ValueChanged<BackdropArtworkSample?>? onArtworkSample;
  final bool landscapeOnly;
  final bool avoidBlankBand;
  final bool fadePreviousTitle;
  final VoidCallback? onArtworkUnavailable;

  @override
  State<CyclingMediaBackdrop> createState() => _CyclingMediaBackdropState();
}

class _CyclingMediaBackdropState extends State<CyclingMediaBackdrop> with WidgetsBindingObserver {
  Timer? _rotationTimer;
  late List<String> _rotationPaths;
  late List<String> _fallbackPaths;
  final Set<String> _failedPaths = <String>{};
  final Set<String> _pendingProviderFailures = <String>{};
  int _rotationIndex = 0;
  bool _lifecycleResumed = true;
  bool _tickerEnabled = true;
  bool _disableAnimations = false;
  bool _reducedEffects = false;

  @override
  void initState() {
    super.initState();
    _reducedEffects = DevicePerformance.isReduced;
    WidgetsBinding.instance.addObserver(this);
    _lifecycleResumed = switch (WidgetsBinding.instance.lifecycleState) {
      null || AppLifecycleState.resumed => true,
      _ => false,
    };
    _replacePaths();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    final disableAnimations = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (_disableAnimations != disableAnimations) {
      _disableAnimations = disableAnimations;
    }
    _restartRotationTimer();
  }

  @override
  void didUpdateWidget(covariant CyclingMediaBackdrop oldWidget) {
    super.didUpdateWidget(oldWidget);
    final tierChanged = _reducedEffects != DevicePerformance.isReduced;
    _reducedEffects = DevicePerformance.isReduced;
    final pathsChanged =
        widget.mediaKey != oldWidget.mediaKey ||
        !listEquals(widget.imagePaths, oldWidget.imagePaths) ||
        !listEquals(widget.fallbackImagePaths, oldWidget.fallbackImagePaths);
    if (pathsChanged) {
      _replacePaths();
    }
    if (tierChanged ||
        pathsChanged ||
        widget.active != oldWidget.active ||
        widget.rotationInterval != oldWidget.rotationInterval) {
      _restartRotationTimer();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycleResumed = state == AppLifecycleState.resumed;
    if (_lifecycleResumed) {
      _restartRotationTimer();
    } else {
      _rotationTimer?.cancel();
      _rotationTimer = null;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _rotationTimer?.cancel();
    super.dispose();
  }

  void _replacePaths() {
    _rotationPaths = _uniquePaths(widget.imagePaths);
    final rotating = _rotationPaths.toSet();
    _fallbackPaths = _uniquePaths(widget.fallbackImagePaths).where((path) => !rotating.contains(path)).toList();
    _failedPaths.clear();
    _pendingProviderFailures.clear();
    _rotationIndex = 0;
  }

  static List<String> _uniquePaths(List<String> paths) {
    if (paths.isEmpty) return const [];
    final unique = <String>[];
    for (final path in paths) {
      if (path.isEmpty || unique.contains(path)) continue;
      unique.add(path);
    }
    return unique;
  }

  int get _usableRotationCount => _rotationPaths.where((path) => !_failedPaths.contains(path)).length;

  bool get _canRotate =>
      widget.active &&
      !DevicePerformance.isReduced &&
      _lifecycleResumed &&
      _tickerEnabled &&
      !_disableAnimations &&
      _usableRotationCount > 1;

  void _restartRotationTimer() {
    _rotationTimer?.cancel();
    _rotationTimer = null;
    if (!_canRotate) return;
    _rotationTimer = Timer(widget.rotationInterval, _handleRotationTimer);
  }

  void _handleRotationTimer() {
    _rotationTimer = null;
    if (!mounted) return;
    if (!_canRotate) return;
    _advanceRotation();
    _restartRotationTimer();
  }

  void _advanceRotation() {
    if (_rotationPaths.isEmpty) return;
    for (var offset = 1; offset <= _rotationPaths.length; offset++) {
      final next = (_rotationIndex + offset) % _rotationPaths.length;
      if (_failedPaths.contains(_rotationPaths[next])) continue;
      if (next == _rotationIndex) return;
      setState(() => _rotationIndex = next);
      return;
    }
  }

  String? get _currentPath {
    if (_rotationPaths.isNotEmpty && !_failedPaths.contains(_rotationPaths[_rotationIndex])) {
      return _rotationPaths[_rotationIndex];
    }
    for (var offset = 0; offset < _rotationPaths.length; offset++) {
      final index = (_rotationIndex + offset) % _rotationPaths.length;
      if (!_failedPaths.contains(_rotationPaths[index])) return _rotationPaths[index];
    }
    for (final path in _fallbackPaths) {
      if (!_failedPaths.contains(path)) return path;
    }
    return null;
  }

  void _handleImageError(Object? key) {
    final path = key is String ? key : null;
    if (!mounted || path == null || _failedPaths.contains(path)) return;
    setState(() {
      _failedPaths.add(path);
      _pendingProviderFailures.remove(path);
      final rotationPosition = _rotationPaths.indexOf(path);
      if (rotationPosition >= 0) {
        for (var offset = 1; offset <= _rotationPaths.length; offset++) {
          final next = (rotationPosition + offset) % _rotationPaths.length;
          if (_failedPaths.contains(_rotationPaths[next])) continue;
          _rotationIndex = next;
          break;
        }
      }
    });
    _restartRotationTimer();
  }

  ImageProvider? _providerFor(BuildContext context, String path, File? localFile) {
    final providerOverride = widget.imageProviderResolver;
    if (providerOverride != null) return providerOverride(path);

    final size = MediaQuery.sizeOf(context);
    final width = widget.width.isFinite && widget.width > 0 ? widget.width : size.width;
    final height = widget.height.isFinite && widget.height > 0 ? widget.height : size.height;
    final pixelRatio = MediaImageHelper.artworkPixelRatio(context, imageType: widget.imageType);
    final (memWidth, memHeight) = MediaImageHelper.getMemCacheDimensions(
      displayWidth: (width * pixelRatio).round(),
      displayHeight: (height * pixelRatio).round(),
      imageType: widget.imageType,
    );

    if (localFile != null) {
      return MediaImageHelper.boundedDecode(FileImage(localFile), memWidth: memWidth, memHeight: memHeight);
    }
    if (!widget.allowNetwork) return null;

    final imageUrl = MediaImageHelper.getOptimizedImageUrl(
      client: widget.landscapeOnly && Uri.tryParse(path)?.host == 'images.metahub.space' ? null : widget.client,
      thumbPath: path,
      maxWidth: width,
      maxHeight: height,
      pixelRatio: pixelRatio,
      imageType: widget.imageType,
    );
    if (imageUrl.isEmpty) return null;
    return MediaImageHelper.serverArtworkProvider(imageUrl: imageUrl, memWidth: memWidth, memHeight: memHeight);
  }

  void _reportMissingProvider(String path) {
    if (!_pendingProviderFailures.add(path)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _handleImageError(path);
    });
  }

  Widget _buildCrossfade(
    BuildContext context,
    String? path, {
    required LocalFileResolution localResolution,
    File? localFile,
  }) {
    final pending = localResolution == LocalFileResolution.pending;
    final provider = path == null || pending ? null : _providerFor(context, path, localFile);
    if (widget.imageType == ImageType.featureArt && provider != null) {
      context.read<TvHomeStartupState?>()?.track(context, provider, backdrop: true);
    }
    if (path != null && provider == null && !pending) _reportMissingProvider(path);
    final fadeDuration = _disableAnimations ? Duration.zero : DevicePerformance.reducedDuration(widget.fadeDuration);

    Widget artwork([Color? Function(ImageProvider)? shadowLiftFor, bool waitingForFrame = false]) =>
        _BackdropArtworkCrossfade(
          artworkKey: (widget.mediaKey, path),
          titleKey: widget.fadePreviousTitle ? widget.mediaKey : null,
          imageErrorKey: path,
          image: provider,
          pending: pending || waitingForFrame,
          duration: fadeDuration,
          fit: widget.fit,
          alignment: widget.alignment,
          fallbackColor: widget.fallbackColor,
          onImageError: _handleImageError,
          shadowLiftFor: shadowLiftFor,
        );
    final onSample = widget.onArtworkSample;
    final checkBand = widget.avoidBlankBand && path != null && _usableRotationCount > 1;
    if (onSample == null && !widget.landscapeOnly && !widget.avoidBlankBand) return artwork();
    return ArtworkSampler(
      provider: provider,
      onSample: onSample,
      rejectBlankBand: checkBand,
      onRejected: (widget.landscapeOnly || checkBand) && path != null
          ? () {
              if (_currentPath == path) _handleImageError(path);
            }
          : null,
      builder: (liftFor, waiting, _) => artwork(liftFor, waiting),
    );
  }

  @override
  Widget build(BuildContext context) {
    final path = _currentPath;
    if (path == null) {
      if (widget.onArtworkUnavailable != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _currentPath == null) widget.onArtworkUnavailable?.call();
        });
      }
      return _buildCrossfade(context, null, localResolution: LocalFileResolution.missing);
    }

    final localPath = widget.localArtworkPathResolver?.call(path);
    if (localPath == null) {
      return _buildCrossfade(context, path, localResolution: LocalFileResolution.missing);
    }

    return ResolvedLocalFile(
      path: localPath,
      cacheMissing: true,
      fileExists: widget.localFileExists,
      builder: (context, resolution, file) =>
          _buildCrossfade(context, path, localResolution: resolution, localFile: file),
    );
  }
}

/// Samples the same decoded frame as the backdrop, without another download.
class ArtworkSampler extends StatefulWidget {
  const ArtworkSampler({
    super.key,
    required this.provider,
    this.onSample,
    this.onRejected,
    this.sampleColors = false,
    this.rejectBlankBand = false,
    required this.builder,
  });

  final ImageProvider? provider;
  final ValueChanged<BackdropArtworkSample?>? onSample;
  final VoidCallback? onRejected;
  final bool sampleColors;
  final bool rejectBlankBand;
  final Widget Function(Color? Function(ImageProvider), bool waitingForFrame, BackdropArtworkSample?) builder;

  @override
  State<ArtworkSampler> createState() => _ArtworkSamplerState();
}

class _ArtworkSamplerState extends State<ArtworkSampler> {
  final _samples = <ImageProvider, BackdropArtworkSample?>{};
  ImageStream? _stream;
  ImageStreamListener? _listener;
  int _revision = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _listen();
  }

  @override
  void didUpdateWidget(ArtworkSampler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.provider != oldWidget.provider) _listen();
  }

  void _detach() {
    final listener = _listener;
    if (listener != null) _stream?.removeListener(listener);
    _listener = null;
    _stream = null;
  }

  void _listen() {
    _detach();
    final revision = ++_revision;
    final provider = widget.provider;
    void afterFrame(VoidCallback callback) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && revision == _revision) callback();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    }

    void publish(BackdropArtworkSample? sample) {
      if (widget.onSample != null) afterFrame(() => widget.onSample?.call(sample));
    }

    if (provider == null || _samples.containsKey(provider)) {
      publish(_samples[provider]);
      return;
    }
    _stream = provider.resolve(createLocalImageConfiguration(context));
    _listener = ImageStreamListener(
      (frame, _) {
        _detach();
        final onRejected = widget.onRejected;
        if (onRejected != null && frame.image.width / frame.image.height < 1.25) {
          frame.dispose();
          afterFrame(onRejected);
          return;
        }
        void accept(BackdropArtworkSample? sample) {
          if (!mounted || revision != _revision) return;
          setState(() {
            if (_samples.length >= 24) _samples.remove(_samples.keys.first);
            _samples[provider] = sample;
          });
          publish(sample);
        }

        if (widget.onSample == null && !widget.sampleColors && !widget.rejectBlankBand) {
          frame.dispose();
          afterFrame(() => accept(null));
        } else {
          var rejected = false;
          unawaited(
            _sampleBackdrop(
              frame,
              onBlankBand: widget.rejectBlankBand && onRejected != null
                  ? () {
                      rejected = true;
                      afterFrame(onRejected);
                    }
                  : null,
            ).then((sample) {
              if (!rejected) accept(sample);
            }),
          );
        }
      },
      onError: (_, _) {
        _detach();
        final onRejected = widget.onRejected;
        if (onRejected != null) afterFrame(onRejected);
      },
    );
    _stream!.addListener(_listener!);
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(
    (provider) {
      final sample = _samples[provider];
      if (sample == null || sample.brightness >= .42) return null;
      // The neutral lift is strongest in the shadows and leaves white unchanged.
      final lift = ((.42 - sample.brightness) / .34).clamp(0.0, 1.0) * .11;
      return Colors.white.withValues(alpha: lift);
    },
    widget.onRejected != null && widget.provider != null && !_samples.containsKey(widget.provider),
    _samples[widget.provider],
  );
}

Future<BackdropArtworkSample?> _sampleBackdrop(ImageInfo frame, {VoidCallback? onBlankBand}) async {
  const edge = 12;
  ui.Picture? picture;
  ui.Image? sample;
  try {
    final image = frame.image;
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromLTWH(0, 0, edge.toDouble(), edge.toDouble()),
      Paint()..filterQuality = FilterQuality.medium,
    );
    picture = recorder.endRecording();
    sample = await picture.toImage(edge, edge);
    final pixels = await sample.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (pixels == null) return null;
    // Some series banners reserve a solid white strip for a missing logo.
    // Only skip when the centre is blank edge-to-edge and both edges contain art.
    if (onBlankBand != null) {
      int white(int row) {
        var count = 0;
        for (var x = 0; x < edge; x++) {
          final i = (row * edge + x) * 4;
          if (pixels.getUint8(i) >= 247 && pixels.getUint8(i + 1) >= 247 && pixels.getUint8(i + 2) >= 247) count++;
        }
        return count;
      }

      if (white(5) == edge && white(6) == edge && white(0) < 6 && white(edge - 1) < 6) {
        onBlankBand();
        return null;
      }
    }
    var red = 0.0, green = 0.0, blue = 0.0, total = 0.0;
    var brightness = 0.0, chromaTotal = 0.0, alphaTotal = 0.0;
    final regionColors = [List<double>.filled(4, 0), List<double>.filled(4, 0)];
    for (var i = 0; i < pixels.lengthInBytes; i += 4) {
      final r = pixels.getUint8(i), g = pixels.getUint8(i + 1), b = pixels.getUint8(i + 2);
      final alpha = pixels.getUint8(i + 3);
      final chroma = (r - g).abs() + (g - b).abs() + (b - r).abs();
      final weight = (1 + chroma / 64) * alpha;
      red += r * weight;
      green += g * weight;
      blue += b * weight;
      total += weight;
      brightness += (.2126 * r + .7152 * g + .0722 * b) * alpha;
      chromaTotal += chroma * alpha;
      alphaTotal += alpha;
      final region = regionColors[i ~/ (edge * edge * 2)];
      final colorfulWeight = chroma * chroma * alpha;
      region[0] += r * colorfulWeight;
      region[1] += g * colorfulWeight;
      region[2] += b * colorfulWeight;
      region[3] += colorfulWeight;
    }
    if (alphaTotal == 0) return null;
    final tint = Color.fromARGB(255, (red / total).round(), (green / total).round(), (blue / total).round());
    Color regionTint(List<double> region) => region[3] == 0
        ? tint
        : Color.fromARGB(
            255,
            (region[0] / region[3]).round(),
            (region[1] / region[3]).round(),
            (region[2] / region[3]).round(),
          );
    return (
      tint: tint,
      upperTint: regionTint(regionColors.first),
      lowerTint: regionTint(regionColors.last),
      brightness: brightness / (255 * alphaTotal),
      chroma: chromaTotal / (510 * alphaTotal),
    );
  } catch (_) {
    return null;
  } finally {
    sample?.dispose();
    picture?.dispose();
    frame.dispose();
  }
}

class _BackdropArtworkCrossfade extends StatefulWidget {
  const _BackdropArtworkCrossfade({
    required this.artworkKey,
    required this.titleKey,
    required this.imageErrorKey,
    required this.image,
    required this.pending,
    required this.duration,
    required this.fit,
    required this.alignment,
    required this.fallbackColor,
    required this.onImageError,
    this.shadowLiftFor,
  });

  final Object? artworkKey;
  final Object? titleKey;
  final Object? imageErrorKey;
  final ImageProvider? image;
  final bool pending;
  final Duration duration;
  final BoxFit fit;
  final Alignment alignment;
  final Color fallbackColor;
  final ValueChanged<Object?> onImageError;
  final Color? Function(ImageProvider)? shadowLiftFor;

  @override
  State<_BackdropArtworkCrossfade> createState() => _BackdropArtworkCrossfadeState();
}

class _BackdropArtworkCrossfadeState extends State<_BackdropArtworkCrossfade> with SingleTickerProviderStateMixin {
  late final AnimationController _fade;

  /// The key this state last acted on. Not interchangeable with
  /// `oldWidget.artworkKey`: the element can be updated more than once between
  /// the frames this state reacts to, so `oldWidget` can still carry a key this
  /// state has already transitioned away from, which would restart a finished
  /// fade and leave both layers painted.
  late Object? _currentKey = widget.artworkKey;
  late Object? _baseTitle = widget.titleKey;
  late ImageProvider? _base = widget.pending ? null : widget.image;
  late Object? _baseErrorKey = widget.imageErrorKey;
  ImageProvider? _incoming;
  Object? _incomingErrorKey;
  bool _incomingIsColor = false;
  bool _fadeStarted = false;

  @override
  void initState() {
    super.initState();
    _fade = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didUpdateWidget(covariant _BackdropArtworkCrossfade oldWidget) {
    super.didUpdateWidget(oldWidget);
    _fade.duration = widget.duration;
    if (widget.artworkKey == _currentKey) {
      if (widget.pending) return;
      if (oldWidget.pending) {
        _transitionToIncoming();
        return;
      }
      if (widget.image != null && widget.image != _base && _incoming == null) {
        _base = widget.image;
        _baseErrorKey = widget.imageErrorKey;
      }
      return;
    }

    _currentKey = widget.artworkKey;
    if (widget.pending) {
      if (_base == null && _incoming != null && _fade.value == 1) {
        _base = _incoming;
        _baseErrorKey = _incomingErrorKey;
      }
      setState(() {
        _fade.stop();
        _dropIncoming();
      });
      return;
    }
    if (widget.image != null && widget.image == _base) {
      _baseTitle = widget.titleKey;
      _baseErrorKey = widget.imageErrorKey;
      _fade.stop();
      _dropIncoming();
      return;
    }

    _transitionToIncoming();
  }

  void _transitionToIncoming() {
    setState(() {
      _fade.stop();
      _fade.value = 0;
      _fadeStarted = false;
      _incoming = widget.image;
      _incomingErrorKey = widget.imageErrorKey;
      _incomingIsColor = widget.image == null;
      if (_incoming == null) _startFade();
    });
  }

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  void _startFade() {
    if (_fadeStarted) return;
    _fadeStarted = true;
    _fade.forward().whenComplete(_promoteIncoming);
  }

  void _promoteIncoming() {
    if (!mounted) return;
    setState(() {
      _base = _incoming;
      _baseTitle = widget.titleKey;
      _baseErrorKey = _incomingErrorKey;
      _dropIncoming();
    });
  }

  void _dropIncoming() {
    _incoming = null;
    _incomingErrorKey = null;
    _incomingIsColor = false;
    _fadeStarted = false;
    _fade.value = 0;
  }

  void _reportError(Object? imageErrorKey) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onImageError(imageErrorKey);
    });
  }

  Widget _image(ImageProvider provider, Object? imageErrorKey, {Animation<double>? opacity}) {
    final incoming = opacity != null;
    final shadowLift = widget.shadowLiftFor?.call(provider);
    return Image(
      key: incoming ? ValueKey<ImageProvider>(provider) : null,
      image: provider,
      fit: widget.fit,
      filterQuality: MediaImageHelper.artworkFilterQuality(context, ImageType.art),
      alignment: widget.alignment,
      excludeFromSemantics: true,
      gaplessPlayback: true,
      color: shadowLift,
      colorBlendMode: shadowLift == null ? null : BlendMode.srcATop,
      opacity: opacity,
      frameBuilder: !incoming
          ? null
          : (context, child, frame, wasSynchronouslyLoaded) {
              if (frame != null || wasSynchronouslyLoaded) {
                _startFade();
              }
              return child;
            },
      errorBuilder: (context, error, stackTrace) {
        _reportError(imageErrorKey);
        return incoming ? const SizedBox.shrink() : ColoredBox(color: widget.fallbackColor);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_base != null) _image(_base!, _baseErrorKey) else ColoredBox(color: widget.fallbackColor),
        // A slow image must not leave the previous movie behind the new title.
        if (widget.titleKey != null && _baseTitle != widget.titleKey && _base != null)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: widget.duration,
            curve: Curves.easeOut,
            builder: (_, opacity, _) => ColoredBox(color: widget.fallbackColor.withValues(alpha: opacity)),
          ),
        if (_incoming != null) _image(_incoming!, _incomingErrorKey, opacity: _fade),
        if (_incomingIsColor)
          AnimatedBuilder(
            animation: _fade,
            builder: (context, _) =>
                ColoredBox(color: widget.fallbackColor.withValues(alpha: widget.fallbackColor.a * _fade.value)),
          ),
      ],
    );
  }
}
