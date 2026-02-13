import 'dart:math';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';

class FlappyGame extends FlameGame with TapDetector {
  double birdY = 300;
  double velocity = 0;

  final double gravity = 900;
  final double jumpForce = -300;

  //pipe
  double pipeX = 400;
  double pipeGap = 180;
  double pipeHeight = 200;

  int score = 0;
  bool gameover = false;

  @override
  void update(double dt) {
    super.update(dt);
    if (gameover) return;

    //bird physics
    velocity += gravity * dt;
    birdY += velocity * dt;

    //pipe movement
    pipeX -= 200 * dt;
    if (pipeX < -80) {
      pipeX = size.x;
      pipeHeight = Random().nextDouble() * 300 + 50;
      score++;
    }

    //collision detection
    if (birdY < 0 || birdY > size.y - 40) {
      gameover = true;
    }

    if (pipeX < 80 && pipeX + 80 > 80) {
      if (birdY < pipeHeight || birdY + 40 > pipeHeight + pipeGap) {
        gameover = true;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    //background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = const Color.fromARGB(255, 45, 65, 100),
    );

    // Pig dari Angry Birds di background
    // kepala pig
    canvas.drawCircle(
      Offset(size.x - 100, size.y - 120),
      40,
      Paint()..color = const Color.fromARGB(255, 76, 158, 56),
    );
    
    // telinga kiri pig
    canvas.drawCircle(
      Offset(size.x - 130, size.y - 150),
      12,
      Paint()..color = const Color.fromARGB(255, 76, 158, 56),
    );
    
    // telinga kanan pig
    canvas.drawCircle(
      Offset(size.x - 70, size.y - 150),
      12,
      Paint()..color = const Color.fromARGB(255, 76, 158, 56),
    );
    
    // mata kiri pig
    canvas.drawCircle(
      Offset(size.x - 115, size.y - 125),
      4,
      Paint()..color = Colors.black,
    );
    
    // mata kanan pig
    canvas.drawCircle(
      Offset(size.x - 85, size.y - 125),
      4,
      Paint()..color = Colors.black,
    );
    
    // snout pig
    canvas.drawCircle(
      Offset(size.x - 100, size.y - 100),
      10,
      Paint()..color = const Color.fromARGB(255, 120, 180, 90),
    );
    
    // lubang hidung kiri pig
    canvas.drawCircle(
      Offset(size.x - 106, size.y - 100),
      2,
      Paint()..color = Colors.black,
    );
    
    // lubang hidung kanan pig
    canvas.drawCircle(
      Offset(size.x - 94, size.y - 100),
      2,
      Paint()..color = Colors.black,
    );

    // Red Bird dari Angry Birds
    // kepala utama
    canvas.drawCircle(
      Offset(60, birdY),
      18,
      Paint()..color = const Color.fromARGB(255, 255, 68, 68),
    );
    
    // mata kiri
    canvas.drawCircle(
      Offset(50, birdY - 8),
      4,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(50, birdY - 8),
      2.5,
      Paint()..color = Colors.black,
    );
    
    // mata kanan
    canvas.drawCircle(
      Offset(70, birdY - 8),
      4,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(70, birdY - 8),
      2.5,
      Paint()..color = Colors.black,
    );
    
    // paruh (orange/kuning)
    var beak = Path();
    beak.moveTo(75, birdY + 2);
    beak.lineTo(88, birdY + 4);
    beak.lineTo(75, birdY + 8);
    beak.close();
    canvas.drawPath(
      beak,
      Paint()..color = const Color.fromARGB(255, 255, 150, 0),
    );
    
    // alis marah di atas mata
    canvas.drawLine(
      Offset(45, birdY - 15),
      Offset(54, birdY - 18),
      Paint()
        ..color = Colors.black
        ..strokeWidth = 2,
    );
    canvas.drawLine(
      Offset(66, birdY - 18),
      Offset(75, birdY - 15),
      Paint()
        ..color = Colors.black
        ..strokeWidth = 2,
    );

    //pipe atas
    canvas.drawRect(
      Rect.fromLTWH(pipeX, 0, 60, pipeHeight),
      Paint()..color = const Color.fromARGB(255, 34, 139, 34),
    );
    //pinggiran pipe atas
    canvas.drawRect(
      Rect.fromLTWH(pipeX - 5, pipeHeight - 20, 70, 20),
      Paint()..color = const Color.fromARGB(255, 34, 139, 34),
    );

    //pipe bawah
    canvas.drawRect(
      Rect.fromLTWH(pipeX, pipeHeight + pipeGap, 60, size.y),
      Paint()..color = const Color.fromARGB(255, 34, 139, 34),
    );
    //pinggiran pipe bawah
    canvas.drawRect(
      Rect.fromLTWH(pipeX - 5, pipeHeight + pipeGap, 70, 20),
      Paint()..color = const Color.fromARGB(255, 34, 139, 34),
    );

    //score
    drawText(canvas, 'Score: $score', 10, 10);

    if (gameover) {
      drawText(canvas, 'Game Over', size.x / 2 - 80, size.y / 2);
      drawText(canvas, 'Tap to Restart', size.x / 2 - 100, size.y / 2 + 40);
    }
  }

  @override
  void onTapDown(TapDownInfo info) {
    super.onTapDown(info);
    if (gameover) {
      resetGame();
    } else {
      velocity = jumpForce;
    }
  }

  void resetGame() {
    gameover = false;
    birdY = 300;
    velocity = 0;
    pipeX = 400;
    pipeHeight = 200;
    score = 0;
  }

  //score
  void drawText(Canvas canvas, String text, double x, double y) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 40,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(x, y));
  }
}