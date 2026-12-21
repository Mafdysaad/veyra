import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Obstacle extends PositionComponent {
  Obstacle() : super(size: Vector2(35, 45));
  double speed = 200;
  @override
  void update(double dt) {
    super.update(dt);

    position.x -= speed * dt;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()..color = Colors.brown;

    canvas.drawRect(size.toRect(), paint);
  }
}
