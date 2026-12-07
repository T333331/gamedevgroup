//Alan

class Player {

int x,y,w,h,health,speed;
PImage p1;

Player(int startX, int startY) { // the code wouldnt run without the startX and startY or smth
x = startX;
y = startY; // position
w = 50;
h = 50;
speed = 4;
health = 5;
max_hp = 5;
p1 = loadImage("Sprite in 128 pixels.png");
}

void display() {
pushStyle (); // svae the current settings imagemode being center
  imageMode (CENTER);// change only the player
image(p1,x,y, w = 128, h = 128); // centers the image if you wanna adjust the sprite just change w and h
popStyle();// make image mode corner again

//healthbar(); if needed uncomment
}
void move() {}

void attack() {}

void fire() {}

void update() {

if (keyPressed) {
  if (key =='w' || key == 'W') y -= speed;
  if (key =='s' || key == 'S') y += speed;
  if (key =='a' || key == 'A') x -= speed;
  if (key =='d' || key == 'D') x += speed;
  }
  
  // keep the player in the worlds
  x = constrain(x, w/2, WorldW - w/2);
  y = constrain(y, h/2, WorldH - h/2);

} 

//Alan
void healthbar() {

  //float hp_cap = (float) hp/max_hp;
  // Health bar background (red)
  //fill(255, 0, 0);
  //rect(x - 25, y - 45, 50, 8);
  // if HP bar is needed then uncomment these.
// not tested in game so might crash or not

  // Actual current health (green)
  //fill(0, 255, 0);
  //rect(x - 25, y - 45, constrain(hp_cap * 50, 0, 50), 8);
} // 


}
