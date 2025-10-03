void mouseReleased() {
  if (mode == intro) {
    if (dist(mouseX, mouseY, 300, 300)<75) {
      mode = game;
    }
  } else if (mode == game) {
    for (int j = 0; j<dh; j++) {
      bubbles[j].randomize();
    }
    if (matching == 0) {
      if (mouseX <= 300) {
        score+=1;
        success.play();
        word_gen();
      } else if (mouseX >300) {
        mode = gameO;
        failure.play();
      }
    } else if (matching == 1 ) {
      if (mouseX >300) {
        score+=1;
        success.play();
        word_gen();
      } else if (mouseX <= 300) {
        mode =gameO;
        failure.play();
      }
    }
  } else if (mode == gameO && dist(mouseX, mouseY, 550, 550) < 25) {
    score=0;
    textSize = 30;
    mode = game;
  }
}
