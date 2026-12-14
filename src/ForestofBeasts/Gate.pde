// Diana Neal
class Gate {
  int x, y, w, h;
  PImage g1, d10;

  Gate(int gx, int gy) {
    this.x = gx;
    this.y = gy;
    w = 50;
    h = 50;
    d10 = loadImage("Door (2).png");
    g1 = loadImage("Door (3).png");
  }

  void display() {
    if (lvl2score==6) {
      image(d10, x, y);
    } else {
      image(g1, x, y);
    }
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
