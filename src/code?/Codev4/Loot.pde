// Diana Neal
class Loot {
  //item class number 3 that's supposed to increase damage. 
  int x, y, w, h;
  PImage i1;

  Loot(int itx, int ity) {
    this.x = itx;
    this.y = ity;
    w = 50;
    h = 50;
    i1 = loadImage("Upgrade.png");
  }

  void display() {
    image(i1, x, y);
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
