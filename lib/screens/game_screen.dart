import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'dart:io';
import '../models/coloring_state.dart';
import '../engine/svg_parser.dart';
import '../engine/coloring_canvas.dart';
import '../widgets/color_palette.dart';
import 'masterpiece_screen.dart';

class GameScreen extends StatefulWidget {
  final String assetPath;

  const GameScreen({super.key, required this.assetPath});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<SVGRegion>? _regions;
  bool _isLoading = true;
  late ConfettiController _confettiController;
  final ScreenshotController _screenshotController = ScreenshotController();

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _loadSvg();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(GameScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.assetPath != widget.assetPath) {
      _loadSvg();
    }
  }

  Future<void> _loadSvg() async {
    setState(() => _isLoading = true);
    try {
      final svgString = await rootBundle.loadString(widget.assetPath);
      final regions = SvgPathParser.parse(svgString);
      
      // Update state with total region count
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<ColoringState>(context, listen: false).setTotalRegions(regions.length);
      });

      setState(() {
        _regions = regions;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading SVG: $e");
    }
  }

  Future<void> _saveMasterpiece() async {
    final state = Provider.of<ColoringState>(context, listen: false);
    
    // Capture the screenshot
    final image = await _screenshotController.capture();
    if (image != null) {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'masterpiece_${DateTime.now().millisecondsSinceEpoch}.png';
      final imagePath = '${directory.path}/$fileName';
      final imageFile = File(imagePath);
      await imageFile.writeAsBytes(image);

      // Save to shared prefs via state
      await state.saveAsMasterpiece(imagePath);

      // Save to gallery
      await GallerySaver.saveImage(imagePath, albumName: "CrayonWorld");

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Masterpiece saved to gallery!"), backgroundColor: Colors.green),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<ColoringState>(context);
    
    // Trigger confetti if finished
    if (state.isFinished) {
      _confettiController.play();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Crayon World", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.orange,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.undo, color: state.canUndo ? Colors.orange : Colors.grey),
            onPressed: state.canUndo ? () => state.undo() : null,
          ),
          IconButton(
            icon: Icon(Icons.redo, color: state.canRedo ? Colors.orange : Colors.grey),
            onPressed: state.canRedo ? () => state.redo() : null,
          ),
          IconButton(
            icon: const Icon(Icons.save_alt, color: Colors.blue),
            onPressed: _saveMasterpiece,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => state.reset(),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Center(
                        child: Screenshot(
                          controller: _screenshotController,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            height: MediaQuery.of(context).size.width * 0.9,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: ColoringCanvas(
                                regions: _regions!,
                                originalSize: const Size(100, 100),
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
              const ColorPalette(),
              const SizedBox(height: 20),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange, Colors.purple],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MasterpieceScreen()),
          );
        },
        backgroundColor: Colors.orange,
        child: const Icon(Icons.collections),
      ),
    );
  }
}
