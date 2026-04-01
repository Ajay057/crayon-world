import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/coloring_state.dart';
import 'svg_parser.dart';

class ColoringCanvas extends StatefulWidget {
  final List<SVGRegion> regions;
  final Size originalSize;

  const ColoringCanvas({
    super.key,
    required this.regions,
    required this.originalSize,
  });

  @override
  State<ColoringCanvas> createState() => _ColoringCanvasState();
}

class _ColoringCanvasState extends State<ColoringCanvas> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double scaleX = constraints.maxWidth / widget.originalSize.width;
        final double scaleY = constraints.maxHeight / widget.originalSize.height;
        final double scale = scaleX < scaleY ? scaleX : scaleY;
        
        // Center the SVG
        final double dx = (constraints.maxWidth - widget.originalSize.width * scale) / 2;
        final double dy = (constraints.maxHeight - widget.originalSize.height * scale) / 2;

        return GestureDetector(
          onTapDown: (details) {
            final localPosition = details.localPosition;
            // Map tap to original SVG coordinates
            final originalX = (localPosition.dx - dx) / scale;
            final originalY = (localPosition.dy - dy) / scale;
            final tapPoint = Offset(originalX, originalY);

            // Find which region was tapped
            final state = Provider.of<ColoringState>(context, listen: false);
            for (var region in widget.regions.reversed) {
              if (region.path.contains(tapPoint)) {
                state.colorPath(region.id);
                break;
              }
            }
          },
          child: CustomPaint(
            size: Size.infinite,
            painter: SvgPainter(
              regions: widget.regions,
              state: context.watch<ColoringState>(),
              scale: scale,
              offset: Offset(dx, dy),
            ),
          ),
        );
      },
    );
  }
}

class SvgPainter extends CustomPainter {
  final List<SVGRegion> regions;
  final ColoringState state;
  final double scale;
  final Offset offset;

  SvgPainter({
    required this.regions,
    required this.state,
    required this.scale,
    required this.offset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(offset.dx, offset.dy);
    canvas.scale(scale);

    for (var region in regions) {
      final fillPaint = Paint()
        ..color = state.getPathColor(region.id, region.defaultColor)
        ..style = PaintingStyle.fill;
      
      final strokePaint = Paint()
        ..color = Colors.black
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0 / scale; // Keep stroke thickness consistent

      canvas.drawPath(region.path, fillPaint);
      canvas.drawPath(region.path, strokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant SvgPainter oldDelegate) => true;
}
