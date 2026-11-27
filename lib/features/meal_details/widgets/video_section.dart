import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../core/constants/app_sizes_utils.dart';

/// Builds the embedded video; replaced in widget tests (no WebView there).
typedef VideoBuilder = Widget Function(BuildContext context, String videoId);

/// Embedded YouTube player (never an external link).
class VideoSection extends StatefulWidget {
  const VideoSection({super.key, required this.url, this.builder});

  final String url;
  final VideoBuilder? builder;

  @override
  State<VideoSection> createState() => _VideoSectionState();
}

class _VideoSectionState extends State<VideoSection>
    with WidgetsBindingObserver {
  YoutubePlayerController? _controller;
  String? _videoId;

  @override
  void initState() {
    super.initState();
    _videoId = widget.url.isEmpty
        ? null
        : YoutubePlayerController.convertUrlToId(widget.url);
    if (_videoId != null && widget.builder == null) {
      _controller = YoutubePlayerController.fromVideoId(
        videoId: _videoId!,
        autoPlay: false,
        params: const YoutubePlayerParams(
          showFullscreenButton: true,
          strictRelatedVideos: true,
        ),
      );
      WidgetsBinding.instance.addObserver(this);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _controller?.pauseVideo();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Leaving the screen stops playback.
    _controller?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = _videoId;
    if (id == null) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: AppRadius.card,
        ),
        child: Row(
          children: [
            Icon(
              Icons.videocam_off_outlined,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.md),
            const Expanded(
              child: Text('No video is available for this recipe.'),
            ),
          ],
        ),
      );
    }
    final builder = widget.builder;
    return ClipRRect(
      borderRadius: AppRadius.card,
      child: builder != null
          ? builder(context, id)
          : YoutubePlayer(controller: _controller!, aspectRatio: 16 / 9),
    );
  }
}
