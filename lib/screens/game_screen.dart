import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/coloring_state.dart';
import '../engine/svg_parser.dart';
import '../engine/coloring_canvas.dart';
import '../widgets/color_palette.dart';

class GameScreen extends StatefulWidget {
  final String assetPath;

  const GameScreen({super.key, required this.assetPath});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<SVGRegion>? _regions;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSvg();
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
      setState(() {
        _regions = regions;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading SVG: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Crayon World", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.orange,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => Provider.of<ColoringState>(context, listen: false).reset(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : Container(
                    margin: const EdgeInsets.all(20),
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
                        originalSize: const Size(100, 100), // Match SVG viewBox
                      ),
                    ),
                  ),
          ),
          ColorPalette(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
