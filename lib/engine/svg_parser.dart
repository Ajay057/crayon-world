import 'dart:ui';
import 'package:path_parsing/path_parsing.dart';
import 'package:xml/xml.dart';

class SVGRegion {
  final String id;
  final Path path;
  final Color defaultColor;

  SVGRegion({required this.id, required this.path, this.defaultColor = const Color(0xFFFFFFFF)});
}

class SvgPathParser {
  static List<SVGRegion> parse(String svgString) {
    final document = XmlDocument.parse(svgString);
    final List<SVGRegion> regions = [];
    
    final paths = document.findAllElements('path');
    for (var node in paths) {
      final id = node.getAttribute('id') ?? 'path_${regions.length}';
      final d = node.getAttribute('d');
      if (d != null) {
        final path = Path();
        writeSvgPathDataToPath(d, SVGPathProxy(path));
        regions.add(SVGRegion(id: id, path: path));
      }
    }
    
    // Also handle circles if needed
    final circles = document.findAllElements('circle');
    for (var node in circles) {
      final id = node.getAttribute('id') ?? 'circle_${regions.length}';
      final cx = double.tryParse(node.getAttribute('cx') ?? '0') ?? 0;
      final cy = double.tryParse(node.getAttribute('cy') ?? '0') ?? 0;
      final r = double.tryParse(node.getAttribute('r') ?? '0') ?? 0;
      
      final path = Path()..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));
      regions.add(SVGRegion(id: id, path: path));
    }

    return regions;
  }
}

class SVGPathProxy implements PathProxy {
  final Path path;
  SVGPathProxy(this.path);

  @override
  void close() => path.close();

  @override
  void cubicTo(double x1, double y1, double x2, double y2, double x3, double y3) {
    path.cubicTo(x1, y1, x2, y2, x3, y3);
  }

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);

  @override
  void quadTo(double x1, double y1, double x2, double y2) {
    path.quadraticBezierTo(x1, y1, x2, y2);
  }

  @override
  void arcTo(double rx, double ry, double rotation, bool largeArc, bool sweep,
      double x, double y) {
    path.arcToPoint(
      Offset(x, y),
      radius: Radius.elliptical(rx, ry),
      rotation: rotation,
      largeArc: largeArc,
      clockwise: sweep,
    );
  }
}
