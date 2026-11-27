// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter/material.dart';
import '../../models/event_texture.dart';

export '../../models/event_texture.dart';

/// Paints [texture] in [color] (already faded: the pattern stays behind the
/// text).
class EventTexturePainter extends CustomPainter {
  const EventTexturePainter({required this.texture, required this.color});

  final EventTexture texture;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..isAntiAlias = true;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    switch (texture) {
      case EventTexture.none:
        break;
      case EventTexture.stripes:
        const gap = 9.0;
        paint
          ..strokeWidth = 1.2
          ..style = PaintingStyle.stroke;
        // Lines going up to the right, covering the whole box.
        for (var x = -size.height; x < size.width; x += gap) {
          canvas.drawLine(
            Offset(x, size.height),
            Offset(x + size.height, 0),
            paint,
          );
        }
      case EventTexture.dots:
        const gap = 8.0;
        paint.style = PaintingStyle.fill;
        var row = 0;
        for (var y = gap / 2; y < size.height; y += gap, row++) {
          final shift = row.isOdd ? gap / 2 : 0.0;
          for (var x = gap / 2 + shift; x < size.width; x += gap) {
            canvas.drawCircle(Offset(x, y), 0.9, paint);
          }
        }
      case EventTexture.grid:
        const gap = 10.0;
        paint
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke;
        for (var x = gap; x < size.width; x += gap) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
        }
        for (var y = gap; y < size.height; y += gap) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
        }
      case EventTexture.waves:
        const gap = 9.0, length = 16.0, height = 2.5;
        paint
          ..strokeWidth = 1.2
          ..style = PaintingStyle.stroke;
        for (var y = gap / 2; y < size.height + height; y += gap) {
          final path = Path()..moveTo(0, y);
          for (var x = 0.0; x < size.width; x += length) {
            path
              ..quadraticBezierTo(x + length / 4, y - height, x + length / 2, y)
              ..quadraticBezierTo(
                x + length * 3 / 4,
                y + height,
                x + length,
                y,
              );
          }
          canvas.drawPath(path, paint);
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(EventTexturePainter old) =>
      old.texture != texture || old.color != color;
}
