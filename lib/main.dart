import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

void main() {
  runApp(const MaxStudio());
}

class MaxStudio extends StatelessWidget {
  const MaxStudio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MAX STUDIO',
      theme: ThemeData.dark(),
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
  final picker = ImagePicker();
  File? image;
  final controller = TextEditingController();

  Future<void> chooseImage() async {
    final file = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (file != null) {
      setState(() => image = File(file.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MAX STUDIO ⚡'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            const Text(
              'Create Something Amazing',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: chooseImage,
              icon: const Icon(Icons.image),
              label: const Text('Choose Thumbnail Photo'),
            ),
            const SizedBox(height: 20),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                color: Colors.deepPurple.shade900,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (image != null)
                      Image.file(image!, fit: BoxFit.cover),
                    Center(
                      child: Text(
                        controller.text.isEmpty
                            ? 'YOUR THUMBNAIL'
                            : controller.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.yellow,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Thumbnail Text',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 25),
            const Text(
              'VIDEO EDITOR',
              style: TextStyle(fontSize: 22),
            ),
            const Text(
              'Video editing tools coming next!',
            ),
          ],
        ),
      ),
    );
  }
}
