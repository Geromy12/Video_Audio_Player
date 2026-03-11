import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';

class Video extends StatefulWidget {
  const Video({super.key});

  @override
  State<Video> createState() => _VideoState();
}

class _VideoState extends State<Video> {
  late VideoPlayerController videoController;
  late ChewieController chewieController;

  @override
  void initState() {
    super.initState();
    videoController = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    videoController.initialize();
    chewieController = ChewieController(videoPlayerController: videoController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AspectRatio(
          child: Chewie(controller: chewieController),
          aspectRatio: videoController.value.aspectRatio,
        ),
      ),
    );
  }
}

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController videoController;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    videoController = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    videoController.initialize().then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: .bottomCenter,
          children: [
            AspectRatio(
              child: VideoPlayer(videoController),
              aspectRatio: videoController.value.aspectRatio,
            ),
            VideoProgressIndicator(videoController, allowScrubbing: true),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (isPlaying) {
            videoController.pause();
          } else {
            videoController.play();
          }

          isPlaying = !isPlaying;
          setState(() {});
        },
        child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  late AudioPlayer audioPlayer;

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    audioPlayer.setUrl(
      'https://dn721208.ca.archive.org/0/items/78_deep-purple_larry-clinton-derose-parrishs_gbia0105118b/Deep%20Purple%20-%20Larry%20Clinton%20-%20DeRose%20-%20Parrish%27s.mp3',
    );
    audioPlayer.playingStream.listen((e) {
      print("playing value $e");
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if(audioPlayer.playing){
            audioPlayer.pause();
          }else{
            audioPlayer.play();
          }
        },
        child: Icon(audioPlayer.playing ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}
