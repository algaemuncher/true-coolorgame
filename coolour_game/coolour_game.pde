import processing.sound.*;
SoundFile bgmusic;
SoundFile success;
SoundFile failure;

int dh = 100;
distraction[] bubbles;

color red = #FF0000;
color blue = #0000FF;
color green = #00FF00;
color orange = #FF8400;
color yellow = #FFFF00;
color purple = #A900FF;
color timberwolf = #EADEDA;
color periwinkle = #CBBAED;

String[] words= {"red", "blue", "green", "orange", "yellow", "purple", "timberwolf", "periwinkle"};
color[] colors= {red, blue, green, orange, yellow, purple, timberwolf, periwinkle};
int r, r2;
float textSize=30;
int matching;

int score = 0;
int high_score = 0;

PImage[] here;
int frameNum=42;

PFont gaster;
PFont normal;
PFont fancy;

final int intro = 0;
final int game = 1;
final int gameO = 2;
int mode=intro;

void setup() {
  size(600, 600);
  background(0);
  bgmusic = new SoundFile(this, "black_knife.mp3");
  success = new SoundFile(this,"SUCCESS.wav");
  failure = new SoundFile(this,"FAILURE.wav");
  
  textAlign(CENTER);
  here = new PImage[frameNum];
  int i = 0;
  while (i < frameNum) {

    here[i] = loadImage("here/frame_"+i+".gif");
    i++;
  }

  word_gen();

  bgmusic.loop();

  bubbles = new distraction[dh];
  for (int j = 0; j<dh; j++) {
    bubbles[j] = new distraction(random(0, width), random(0, height));
  }

  gaster = createFont("Wingdings-Regular", 75);
  normal = createFont("Serif", 85);
  fancy = createFont("Katari-Black", 85);
  String[] pfont = PFont.list();
  println(pfont);
}

void draw() {
  if (mode == intro) {
    intro();
  } else if (mode == game) {
    game();
  } else if (mode == gameO) {
    gameO();
  }
}

void game() {
  if (textSize<300) {
    background(0);
    noStroke();
    fill(90);
    rect(0, 0, 300, height);
    fill(165);
    rect(300, 0, 300, height);
    fill(207, 163, 72);
    textFont(gaster);
    text("MATCH", 150, 200);
    text("NONE", 450, 200);
    textFont(normal);
    textSize(textSize);
    fill(colors[r]);
    text(words[r2], 300, 300);
    textSize+=3;
    for (int j = 0; j<dh; j++) {
      bubbles[j].distract();
    }
  } else if (textSize>100 || textSize == 100) {
    mode = gameO;
  }
}

void word_gen() {
  textSize = 30;
  matching = int(random(0, 2));
  r = int(random(0, colors.length));
  if (matching == 0) {
    r2 = r;
  } else if (matching == 1) {
    r2 = int(random(0, colors.length));
    while (r==r2) {
      r2 = int(random(0, colors.length));
    }
  }
}
