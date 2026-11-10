import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:video_player/video_player.dart';

/// Video player for advertisement videos.
///
/// Plays either a local [file] (preview while creating an ad) or a remote
/// [url] (ad details), with play / pause, ±10s seeking, scrubbing, mute and
/// full screen. The inline view and the full-screen page share one
/// controller, so playback continues seamlessly between them.
class AdVideoPlayer extends StatefulWidget {
  const AdVideoPlayer.file(File this.file, {super.key}) : url = null;

  const AdVideoPlayer.network(String this.url, {super.key}) : file = null;

  final File? file;
  final String? url;

  @override
  State<AdVideoPlayer> createState() => _AdVideoPlayerState();
}

class _AdVideoPlayerState extends State<AdVideoPlayer>
    with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initController();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _controller?.pause();
  }

  Future<void> _initController() async {
    final previous = _controller;
    final controller = widget.file != null
        ? VideoPlayerController.file(widget.file!)
        : VideoPlayerController.networkUrl(
            Uri.parse(widget.url!),
            videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
          );

    setState(() {
      _controller = controller;
      _hasError = false;
    });
    await previous?.dispose();

    try {
      await controller.initialize();
      if (mounted && controller == _controller) setState(() {});
    } on Object catch (error) {
      debugPrint(
        'AdVideoPlayer: failed to load ${widget.url ?? widget.file?.path}: '
        '$error',
      );
      if (mounted && controller == _controller) {
        setState(() => _hasError = true);
      }
    }
  }

  Future<void> _openFullScreen() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    await Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => _FullScreenVideoPage(controller: controller),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: controller == null
          ? const AspectRatio(aspectRatio: 16 / 9, child: _LoadingView())
          : ValueListenableBuilder<VideoPlayerValue>(
              valueListenable: controller,
              builder: (context, value, _) {
                if (_hasError || value.hasError) {
                  return AspectRatio(
                    aspectRatio: 16 / 9,
                    child: _ErrorView(onRetry: _initController),
                  );
                }
                if (!value.isInitialized) {
                  return const AspectRatio(
                    aspectRatio: 16 / 9,
                    child: _LoadingView(),
                  );
                }

                // Keep very tall (portrait) videos from taking over the page.
                final frameRatio = value.aspectRatio.clamp(4 / 5, 16 / 9);
                return AspectRatio(
                  aspectRatio: frameRatio,
                  child: ColoredBox(
                    color: AppColors.black,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Center(
                          child: AspectRatio(
                            aspectRatio: value.aspectRatio,
                            child: VideoPlayer(controller),
                          ),
                        ),
                        _VideoControls(
                          controller: controller,
                          isFullScreen: false,
                          onToggleFullScreen: _openFullScreen,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

/// Immersive full-screen playback using the inline player's controller.
class _FullScreenVideoPage extends StatefulWidget {
  const _FullScreenVideoPage({required this.controller});

  final VideoPlayerController controller;

  @override
  State<_FullScreenVideoPage> createState() => _FullScreenVideoPageState();
}

class _FullScreenVideoPageState extends State<_FullScreenVideoPage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    final isLandscapeVideo = widget.controller.value.aspectRatio >= 1;
    SystemChrome.setPreferredOrientations(
      isLandscapeVideo
          ? const [
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]
          : const [DeviceOrientation.portraitUp],
    );
  }

  @override
  void dispose() {
    // Restore the app defaults (all orientations, normal system bars).
    SystemChrome.setPreferredOrientations(const []);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: AspectRatio(
              aspectRatio: widget.controller.value.aspectRatio,
              child: VideoPlayer(widget.controller),
            ),
          ),
          SafeArea(
            child: _VideoControls(
              controller: widget.controller,
              isFullScreen: true,
              onToggleFullScreen: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Overlay with playback controls. Auto-hides while playing; tap to show.
class _VideoControls extends StatefulWidget {
  const _VideoControls({
    required this.controller,
    required this.isFullScreen,
    required this.onToggleFullScreen,
  });

  final VideoPlayerController controller;
  final bool isFullScreen;
  final VoidCallback onToggleFullScreen;

  @override
  State<_VideoControls> createState() => _VideoControlsState();
}

class _VideoControlsState extends State<_VideoControls> {
  static const _autoHideDelay = Duration(seconds: 3);
  static const _seekStep = Duration(seconds: 10);

  bool _visible = true;
  Timer? _hideTimer;

  VideoPlayerController get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    // Already playing (e.g. opening full screen mid-video): hide soon.
    if (_controller.value.isPlaying) _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(_autoHideDelay, () {
      if (mounted && _controller.value.isPlaying) {
        setState(() => _visible = false);
      }
    });
  }

  void _show() {
    setState(() => _visible = true);
    _scheduleHide();
  }

  void _onSurfaceTap() {
    if (_visible && _controller.value.isPlaying) {
      _hideTimer?.cancel();
      setState(() => _visible = false);
    } else {
      _show();
    }
  }

  Future<void> _togglePlay() async {
    final value = _controller.value;
    if (value.isPlaying) {
      await _controller.pause();
      _hideTimer?.cancel();
      setState(() => _visible = true);
      return;
    }
    if (value.isCompleted) await _controller.seekTo(Duration.zero);
    await _controller.play();
    _show();
  }

  Future<void> _seekBy(Duration offset) async {
    final value = _controller.value;
    var target = value.position + offset;
    if (target < Duration.zero) target = Duration.zero;
    if (target > value.duration) target = value.duration;
    await _controller.seekTo(target);
    _show();
  }

  Future<void> _toggleMute() async {
    await _controller.setVolume(_controller.value.volume > 0 ? 0 : 1);
    _show();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final iconScale = widget.isFullScreen ? 1.2 : 1.0;

    // Media controls read left-to-right in every locale.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ValueListenableBuilder<VideoPlayerValue>(
        valueListenable: _controller,
        builder: (context, value, _) {
          final showControls = _visible || !value.isPlaying;
          final isMuted = value.volume == 0;
          final isBuffering = value.isBuffering && value.isPlaying;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _onSurfaceTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (isBuffering)
                  const Center(
                    child: CircularProgressIndicator(color: AppColors.white),
                  ),
                IgnorePointer(
                  ignoring: !showControls,
                  child: AnimatedOpacity(
                    opacity: showControls ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0x66000000),
                                Color(0x00000000),
                                Color(0x00000000),
                                Color(0xB3000000),
                              ],
                              stops: [0, 0.25, 0.55, 1],
                            ),
                          ),
                        ),
                        if (widget.isFullScreen)
                          Positioned(
                            top: 4,
                            left: 4,
                            child: _ControlButton(
                              icon: Icons.close_rounded,
                              tooltip: tr.video_exit_fullscreen,
                              onPressed: widget.onToggleFullScreen,
                            ),
                          ),
                        if (!isBuffering)
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _ControlButton(
                                  icon: Icons.replay_10_rounded,
                                  tooltip: tr.video_rewind_10,
                                  size: 30 * iconScale,
                                  onPressed: () => _seekBy(-_seekStep),
                                ),
                                SizedBox(width: 20 * iconScale),
                                _PlayPauseButton(
                                  value: value,
                                  scale: iconScale,
                                  onPressed: _togglePlay,
                                ),
                                SizedBox(width: 20 * iconScale),
                                _ControlButton(
                                  icon: Icons.forward_10_rounded,
                                  tooltip: tr.video_forward_10,
                                  size: 30 * iconScale,
                                  onPressed: () => _seekBy(_seekStep),
                                ),
                              ],
                            ),
                          ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(12, 0, 4, 4),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                VideoProgressIndicator(
                                  _controller,
                                  allowScrubbing: true,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  colors: VideoProgressColors(
                                    playedColor: AppColors.primaryBlue,
                                    bufferedColor: AppColors.white.withValues(
                                      alpha: 0.45,
                                    ),
                                    backgroundColor: AppColors.white.withValues(
                                      alpha: 0.2,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '${_formatDuration(value.position)} / '
                                      '${_formatDuration(value.duration)}',
                                      style: CustomTextStyle.kTextStyleF12
                                          .copyWith(
                                            color: AppColors.white,
                                            fontFeatures: const [
                                              FontFeature.tabularFigures(),
                                            ],
                                          ),
                                    ),
                                    const Spacer(),
                                    _ControlButton(
                                      icon: isMuted
                                          ? Icons.volume_off_rounded
                                          : Icons.volume_up_rounded,
                                      tooltip: isMuted
                                          ? tr.video_unmute
                                          : tr.video_mute,
                                      onPressed: _toggleMute,
                                    ),
                                    _ControlButton(
                                      icon: widget.isFullScreen
                                          ? Icons.fullscreen_exit_rounded
                                          : Icons.fullscreen_rounded,
                                      tooltip: widget.isFullScreen
                                          ? tr.video_exit_fullscreen
                                          : tr.video_fullscreen,
                                      onPressed: widget.onToggleFullScreen,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static String _formatDuration(Duration duration) {
    String two(int n) => n.toString().padLeft(2, '0');
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return hours > 0
        ? '$hours:${two(minutes)}:${two(seconds)}'
        : '${two(minutes)}:${two(seconds)}';
  }
}

class _PlayPauseButton extends StatelessWidget {
  const _PlayPauseButton({
    required this.value,
    required this.scale,
    required this.onPressed,
  });

  final VideoPlayerValue value;
  final double scale;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final (icon, tooltip) = value.isCompleted
        ? (Icons.replay_rounded, tr.video_replay)
        : value.isPlaying
        ? (Icons.pause_rounded, tr.video_pause)
        : (Icons.play_arrow_rounded, tr.video_play);

    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        elevation: 4,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.all(12 * scale),
            child: Icon(icon, size: 34 * scale, color: AppColors.primaryBlue),
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 24,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: size, color: AppColors.white),
      style: IconButton.styleFrom(
        shadowColor: AppColors.black,
        highlightColor: AppColors.white.withValues(alpha: 0.15),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.black,
      child: Center(child: CircularProgressIndicator(color: AppColors.white)),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.black,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.videocam_off_outlined,
              color: AppColors.white,
              size: 32.sp,
            ),
            hGap8,
            Text(
              context.tr.video_load_error,
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.white,
              ),
            ),
            hGap8,
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(context.tr.video_retry),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.white,
                side: const BorderSide(color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
