// Diana Neal
class Door {
  int x, y, w, h;
  PImage d1;

  Door(int dx, int dy) {
    this.x = dx;
    this.y = dy;
    w = 50;
    h = 50;
    d1 = loadImage("Door.png");
  }

  void display() {
    //image(d1, x,y);
    fill(255);
    rect(700,50,100,100);
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<150) {
      return true;
    } else {
      return false;
    }
  }
  //this is just the rectangle that takes you to the next level. You can change the images if you'd like. 
}
