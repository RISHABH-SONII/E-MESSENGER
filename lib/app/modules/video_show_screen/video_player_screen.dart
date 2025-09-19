/*import 'package:flutter/material.dart';
import 'package:flutter_youtube_view/flutter_youtube_view.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  VideoPlayerScreen({Key? key, required this.videoUrl}) : super(key: key);

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> implements YouTubePlayerListener {
  late String? videoId;
  late VideoPlayerController videoController;
  bool isPlaying = false; // Track playback state
  bool isYoutube = false; // Check if it's a YouTube link

  @override
  void initState() {
    super.initState();

    // Try to get YouTube video ID
    videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);

    // Check if it's a YouTube link
    if (videoId != null) {
      isYoutube = true;
    } else {
      // If not a YouTube link, initialize the video controller for regular videos
      videoController = VideoPlayerController.network(widget.videoUrl)
        ..initialize().then((_) {
          setState(() {
            isPlaying = true;
            videoController.play();
          });
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 18, top: 18),
              child: IconButton(
                icon: Icon(Icons.cancel, color: Colors.white, size: 30),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        body: Center(
          child: Stack(
            children: [
              isYoutube
                  ? FlutterYoutubeView(
                      onViewCreated: onYoutubeViewCreated,
                      listener: this, // Add the YouTube player listener
                      params: YoutubeParam(
                        videoId: videoId!, // Pass the YouTube video ID
                        autoPlay: true,
                        showYoutube: false,
                      ),
                    )
                  : videoController.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: videoController.value.aspectRatio,
                          child: VideoPlayer(videoController),
                        )
                      : Center(
                          child: CircularProgressIndicator(
                            color: Colors.blue,
                          ),
                        ),
              if (!isYoutube && !isPlaying) // Show the play button only when the video is paused
                Positioned(
                  bottom: 80,
                  left: MediaQuery.of(context).size.width / 2 - 25,
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white38),
                    child: IconButton(
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow, // Play button when video is paused
                        color: Colors.black,
                        size: 50,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isPlaying) {
                            videoController.pause();
                          } else {
                            videoController.play();
                          }
                          isPlaying = !isPlaying;
                        });
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Handle YouTube view creation
  void onYoutubeViewCreated(FlutterYoutubeViewController controller) {
    controller.loadOrCueVideo(videoId!, 0.0); // Load the YouTube video
  }

  // Dispose controllers
  @override
  void dispose() {
    if (!isYoutube) {
      videoController.dispose();
    }
    super.dispose();
  }

  // YouTube Player Listener Methods (from YouTubePlayerListener)
  @override
  void onReady() {
    print("YouTube player is ready");
  }

  @override
  void onStateChange(String state) {
    print("YouTube player state: $state");
  }

  @override
  void onError(String error) {
    print("YouTube player error: $error");
  }

  @override
  void onVideoDuration(double duration) {
    print("YouTube video duration: $duration");
  }

  @override
  void onCurrentSecond(double second) {
    print("YouTube current second: $second");
  }

  @override
  void onVideoId(String videoId) {
    print("YouTube video ID: $videoId");
  }
}*/


import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  VideoPlayerScreen({Key? key, required this.videoUrl}) : super(key: key);

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _youtubePlayerController;
  bool isPlaying = false; // Track playback state

  @override
  void initState() {
    super.initState();

    // Try to get YouTube video ID
    String? videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);

    if (videoId != null) {
      _youtubePlayerController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 18, top: 18),
              child: IconButton(
                icon: Icon(Icons.cancel, color: Colors.white, size: 30),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        body: Center(
          child: Stack(
            children: [
              YoutubePlayer(
                controller: _youtubePlayerController,
                liveUIColor: Colors.amber,
              ),
              if (!isPlaying) // Show the play button only when the video is paused
                Positioned(
                  bottom: 80,
                  left: MediaQuery.of(context).size.width / 2 - 25,
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white38),
                    child: IconButton(
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow, // Play button when video is paused
                        color: Colors.black,
                        size: 50,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isPlaying) {
                            _youtubePlayerController.pause();
                          } else {
                            _youtubePlayerController.play();
                          }
                          isPlaying = !isPlaying;
                        });
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _youtubePlayerController.dispose();
    super.dispose();
  }
}

