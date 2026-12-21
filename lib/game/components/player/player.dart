import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Player extends PositionComponent with CollisionCallbacks {
  double speed = 100;
  double gravity = 1000;
  double jumpForce = -500;
  double verticalVelocity = 0;
  double groundY = 0;
  bool isGrounded = true;
  //عامل الضغط اثناء القزف
  double squash = 1.0;
  Player()
    : super(
        size: Vector2(50, 50),
        position: Vector2(100, 300),
        anchor: Anchor.center,
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(CircleHitbox());
  }

  void jump() {
    if (!isGrounded) return;

    isGrounded = false;
    verticalVelocity = jumpForce;

    // Stretch effect when jumping
    squash = 1.2;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!isGrounded) {
      verticalVelocity += gravity * dt;
      position.y += verticalVelocity * dt;

      // Check if the player has landed
      if (position.y >= groundY) {
        position.y = groundY;
        verticalVelocity = 0;
        isGrounded = true;

        // Squash effect on landing
        squash = 0.8;
      }
    }

    // Return smoothly to normal size
    squash += (1.0 - squash) * 5 * dt;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()..color = Colors.deepOrange;
    canvas.save();
    canvas.translate(size.x / 2, size.y / 2);

    canvas.scale(1 / squash, squash);

    canvas.drawCircle(Offset.zero, 25, paint);
    canvas.restore();
  }
}
