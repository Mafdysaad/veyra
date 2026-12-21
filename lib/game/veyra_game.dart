import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:veyra/game/components/obstacles/obstacle.dart';

import 'components/player/player.dart';
import 'components/world/ground.dart';

class VeyraGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late final Player player;

  @override
  Color backgroundColor() {
    return const Color(0xFF87CEEB);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    final groundHeight = size.y * 0.8;

    final ground1 = Ground(
      screenWidth: size.x,
      screenHeight: size.y,
      startX: 0,
    );

    final ground2 = Ground(
      screenWidth: size.x,
      screenHeight: size.y,
      startX: size.x,
    );

    player = Player()..position = Vector2(size.x * 0.2, groundHeight - 25);

    player.groundY = groundHeight - 25;

    add(ground1);
    add(ground2);
    add(player);
    final obstacle = Obstacle()
      ..position = Vector2(size.x * 0.8, groundHeight - 22.5);

    add(obstacle);

    debugPrint('Veyra Game Loaded!');
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    if (player.position.y >= player.groundY) {
      player.jump();
    }
  }
}
