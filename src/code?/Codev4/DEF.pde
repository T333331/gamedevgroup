// Diana Neal
//Item code for the defense item. It just displays it and checks if it's being 'picked up'.
class DEF {
  int x, y, w, h;
  PImage de1;

  DEF(int dex, int dey) {
    this.x = dex;
    this.y = dey;
    w = 50;
    h = 50;
    de1 = loadImage("Gem.png");
  }

  void display() {
    image(de1, x, y);
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  }
}
