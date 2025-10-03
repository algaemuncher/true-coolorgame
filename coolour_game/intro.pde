void intro() {
  background(0);
  frameNum+=1;
  if (frameNum>41) {
    frameNum=0;
  }
  imageMode(CENTER);
  image(here[frameNum], 300, 300);
  if (dist(mouseX, mouseY, 300, 300)<150) {
    stroke(0, 255, 0);
    if (dist(mouseX, mouseY, 300, 300)<37.5) {
      stroke(0, 0, 255);
    }
    fill(255);
    circle(300, 300, 75);
  }
}
