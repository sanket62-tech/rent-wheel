// One-off script to generate a 1024x1024 PNG app icon matching the
// Rent Wheel logo style (dark gradient background + electric-cyan wheel).
// Run with: dart run tool/generate_icon.dart
import 'dart:io';
import 'package:image/image.dart' as img;

void main() {
  const size = 1024;
  final image = img.Image(width: size, height: size, numChannels: 4);

  // Background vertical gradient (#0F2027 -> #1F3A5F) with rounded corners.
  const bgTop = [0x0F, 0x20, 0x27];
  const bgBottom = [0x1F, 0x3A, 0x5F];
  const radius = size * 112 / 512;

  for (var y = 0; y < size; y++) {
    final t = y / (size - 1);
    final r = (bgTop[0] + (bgBottom[0] - bgTop[0]) * t).round();
    final g = (bgTop[1] + (bgBottom[1] - bgTop[1]) * t).round();
    final b = (bgTop[2] + (bgBottom[2] - bgTop[2]) * t).round();
    for (var x = 0; x < size; x++) {
      if (_insideRoundedRect(x, y, size, size, radius)) {
        image.setPixelRgba(x, y, r, g, b, 255);
      } else {
        image.setPixelRgba(x, y, 0, 0, 0, 0);
      }
    }
  }

  final cx = size * 0.5;
  final cy = size * 0.5;

  // Outer wheel ring (electric cyan gradient approximated with single color).
  _drawRing(image, cx, cy, size * 0.30, size * 0.027, _hex('#00D2FF'));

  // Dashed inner ring (white, approximated solid with reduced opacity).
  _drawRing(image, cx, cy, size * 0.145, size * 0.012, _hexAlpha('#FFFFFF', 200));

  // Hub ring (wheel gradient approximated with mid color).
  _drawRing(image, cx, cy, size * 0.09, size * 0.02, _hex('#2C5364'));

  // Spokes
  final spokeColor = _hexAlpha('#FFFFFF', 230);
  final spokeWidth = (size * 0.02).round();
  _drawLine(image, cx, cy - size * 0.08, cx, cy - size * 0.19, spokeWidth, spokeColor);
  _drawLine(image, cx - size * 0.08, cy, cx - size * 0.19, cy, spokeWidth, spokeColor);
  _drawLine(image, cx + size * 0.08, cy, cx + size * 0.19, cy, spokeWidth, spokeColor);

  // Center hub dot
  img.fillCircle(
    image,
    x: cx.round(),
    y: cy.round(),
    radius: (size * 0.027).round(),
    color: _hex('#00D2FF'),
  );

  final pngBytes = img.encodePng(image);
  final outFile = File('assets/img/app_icon.png');
  outFile.writeAsBytesSync(pngBytes);
  // ignore: avoid_print
  print('Wrote ${outFile.path} (${pngBytes.length} bytes)');
}

bool _insideRoundedRect(int x, int y, int w, int h, double r) {
  final dx = x < r
      ? r - x
      : x > w - r
          ? x - (w - r)
          : 0.0;
  final dy = y < r
      ? r - y
      : y > h - r
          ? y - (h - r)
          : 0.0;
  if (dx == 0 || dy == 0) return true;
  return dx * dx + dy * dy <= r * r;
}

img.Color _hex(String hex) {
  final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
  return img.ColorRgba8((value >> 16) & 0xFF, (value >> 8) & 0xFF, value & 0xFF, 255);
}

img.Color _hexAlpha(String hex, int alpha) {
  final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
  return img.ColorRgba8((value >> 16) & 0xFF, (value >> 8) & 0xFF, value & 0xFF, alpha);
}

void _drawRing(img.Image image, double cx, double cy, double radius, double strokeWidth, img.Color color) {
  final outer = radius + strokeWidth / 2;
  final inner = radius - strokeWidth / 2;
  final minX = (cx - outer).floor().clamp(0, image.width - 1);
  final maxX = (cx + outer).ceil().clamp(0, image.width - 1);
  final minY = (cy - outer).floor().clamp(0, image.height - 1);
  final maxY = (cy + outer).ceil().clamp(0, image.height - 1);

  for (var y = minY; y <= maxY; y++) {
    for (var x = minX; x <= maxX; x++) {
      final dx = x + 0.5 - cx;
      final dy = y + 0.5 - cy;
      final dist = (dx * dx + dy * dy);
      if (dist <= outer * outer && dist >= inner * inner) {
        image.setPixel(x, y, color);
      }
    }
  }
}

void _drawLine(img.Image image, double x1, double y1, double x2, double y2, int strokeWidth, img.Color color) {
  img.drawLine(
    image,
    x1: x1.round(),
    y1: y1.round(),
    x2: x2.round(),
    y2: y2.round(),
    color: color,
    thickness: strokeWidth,
  );
}
