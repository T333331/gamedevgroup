// Diana Neal
class FinalDoor {
  int x, y, w, h;
  PImage f1;

  FinalDoor(int fx, int fy) {
    this.x = fx;
    this.y = fy;
    w = 50;
    h = 50;
    f1 = loadImage("Door.png");
  }

  void display() {
    //image(d1, x,y);
    fill(#E3A0DC);
    rect(500,50,100,100);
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
