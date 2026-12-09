// Diana Neal
class Bug { //since all enemy classes are basically the same, I'm only pointing out the differences in every class aside from this. 
  int x, y, w, h; //jsut defines some intergers. 
  int health, gifscore = 0, currentFrame;
  float speedX, speedY; //ints for speed. 
  //PImage e1;

  Bug(int bx, int by) {
    this.x = bx; //defines x and y
    this.y = by;
    w = 50;
    h = 50; //defines width and height. 
    currentFrame = 0;
    health = 1;
  }

  void display() {
      imageMode(CENTER);
      image(Bug, x, y);
      Bug.play(); //adds and plays the gif. 
    
  }

  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  } //boolean for if the player is close without attacking it. 
  boolean Attack(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<120) {
      return true;
    } else {
      return false;
    }
  } //boolean for if the player is close and attacking it. 

  public void move_randomly() {
//This is the code for the bug being able to constantly chase you. There's a tutorial somwhere on youtube if you look hard enough.

    if (abs(x - p1.x) < abs(y - p1.y )){
      if (y<p1.y) {
        speedX = 0;
        speedY = 2;
      } else {
        speedX = 0;
        speedY = -2;
      }
    } else {
      if (x<p1.x) {
        speedX = 2;
        speedY = 0;
      } else {
        speedX = -2;
        speedY = 0;
      }
    }

    x+=speedX;
    y+=speedY;
  }
}
