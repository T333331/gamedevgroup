// Diana Neal
class Enemy {
  int x, y, w, h;
  PImage e1;

  Enemy(int ex, int ey) {
    this.x = ex;
    this.y = ey;
    w = 50;
    h = 50;
    e1 = loadImage("Enemy.png");
  }

  void display() {
    image(e1, x,y);
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  }
  boolean isHit(Arrow a) {
    float dis = dist(x, y, a.x, a.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  }
}
