import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Ground extends PositionComponent {
  Ground({
    required double screenWidth,
    required double screenHeight,
    double startX = 0,
  }) : super(
         position: Vector2(startX, screenHeight * 0.8),
         size: Vector2(screenWidth, screenHeight * 0.2),
       );
  double speed = 200;
  @override
  void update(double dt) {
    super.update(dt);

    position.x -= speed * dt;
    if (position.x <= -size.x) {
      position.x = size.x - 2;
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()..color = const Color(0xFF4E8B43);

    canvas.drawRect(size.toRect(), paint);
    final detailPaint = Paint()..color = const Color(0xFF386B32);

    for (double x = 20; x < size.x; x += 60) {
      canvas.drawRect(Rect.fromLTWH(x, 10, 20, 4), detailPaint);
    }
  }
}
