
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const MaxStudio());
}

class MaxStudio extends StatelessWidget {
  const MaxStudio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Max Studio',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101018),
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurpleAccent,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImagePicker picker = ImagePicker();

  XFile? selectedImage;
  VideoPlayerController? videoController;

  Future<void> pickImage() async {
    final file = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (file != null) {
      setState(() {
        selectedImage = file;
      });
    }
  }

  Future<void> pickVideo() async {
    final file = await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file == null) return;

    await videoController?.dispose();

    final controller = VideoPlayerController.file(
      File(file.path),
    );

    await controller.initialize();

    if (!mounted) {
      await controller.dispose();
      return;
    }

    setState(() {
      selectedImage = null;
      videoController = controller;
    });
  }

  @override
  void dispose() {
    videoController?.dispose();
    super.dispose();
  }

  Widget toolButton(
    IconData icon,
    String name,
    VoidCallback action,
  ) {
    return InkWell(
      onTap: action,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF242436),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.purpleAccent),
            const SizedBox(height: 10),
            Text(name),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MAX STUDIO',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF191927),
        actions: const [
          Icon(Icons.settings),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Max Studio',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Create your videos and thumbnails'),
            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF242436),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.file(
                          File(selectedImage!.path),
                          fit: BoxFit.contain,
                          width: double.infinity,
                          height: 220,
                        ),
                      )
                    : videoController != null
                        ? AspectRatio(
                            aspectRatio:
                                videoController!.value.aspectRatio,
                            child: VideoPlayer(videoController!),
                          )
                        : const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.movie_creation_outlined,
                                size: 65,
                                color: Colors.purpleAccent,
                              ),
                              SizedBox(height: 12),
                              Text('Your editing preview'),
                            ],
                          ),
              ),
            ),

            if (videoController != null) ...[
              const SizedBox(height: 12),
              IconButton(
                onPressed: () {
                  setState(() {
                    if (videoController!.value.isPlaying) {
                      videoController!.pause();
                    } else {
                      videoController!.play();
                    }
                  });
                },
                icon: Icon(
                  videoController!.value.isPlaying
                      ? Icons.pause_circle
                      : Icons.play_circle,
                  size: 45,
                  color: Colors.purpleAccent,
                ),
              ),
            ],

            const SizedBox(height: 28),
            const Text(
              'Editing Tools',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              children: [
                toolButton(
                  Icons.video_library,
                  'Import Video',
                  pickVideo,
                ),
                toolButton(
                  Icons.image,
                  'Import Photo',
                  pickImage,
                ),
                toolButton(
                  Icons.photo_size_select_actual,
                  'Thumbnail Maker',
                  pickImage,
                ),
                toolButton(
                  Icons.music_note,
                  'Music',
                  pickVideo,
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'MAX STUDIO • CREATE SOMETHING AMAZING',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
