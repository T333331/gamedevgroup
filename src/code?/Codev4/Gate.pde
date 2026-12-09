// Diana Neal
class Gate {
  int x, y, w, h;
  PImage g1;

  Gate(int gx, int gy) {
    this.x = gx;
    this.y = gy;
    w = 50;
    h = 50;
    g1 = loadImage("Door.png");
  }

  void display() {
    //image(d1, x,y);
    fill(255,117,8);
    rect(1400,50,100,100);
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<150) {
      return true;
    } else {
      return false;
    }
  }
}
  //this is just the rectangle that takes you to the next level. You can change the images if you'd like. 
