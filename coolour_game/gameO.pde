void gameO() {
  if (score > high_score) {
    high_score = score;
  }
  background(255);
  textSize(75);
  textFont(fancy);
  text("Your score: " +score, 300, 200);
  text("High score: "+high_score, 300, 400);

  if (dist(mouseX, mouseY, 550, 550)<25) {
    stroke(255, 0, 0);
  } else {
    stroke(0);
  }
  fill(142);
  circle(550, 550, 50);
  fill(0);
  stroke(0);
  ellipse(550, 550, 30, 8);
  pushMatrix();
  translate(556, 545);
  rotate(PI/6);
  ellipse(0, 0, 20, 8);
  popMatrix();
  pushMatrix();
  translate(556, 555);
  rotate(5*PI/6);
  ellipse(0, 0, 20, 8);
  popMatrix();
}

class distraction {
  float x, y,s=0,t=0;
  distraction(float exse, float why) {
    x = exse;
    y = why;
  }

  void distract(){
    noStroke();
    fill(colors[r],t);
    circle(x,y,s);
    if (s>75){
      s=0;
      t=0;
    } else {
      s+=0.8;
      t=map(s,0,75,150,0);
    }
  }
  void randomize(){
    x = random(0,width);
    y = random(0,height);
    s=0;
    t=s;
  }
}
