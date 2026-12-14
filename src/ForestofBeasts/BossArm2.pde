// Diana Neal
class BossArm2 {
  int x, y, w, h, health;
PImage b2;
  BossArm2(int ax, int ay) {
    this.x = ax;
    this.y = ay;
    w = 50;
    h = 50;
    health = 5;
    b2= loadImage("BD (1).png");
  }

  void display() {
    image(Indicator,1100,1050);
    imageMode(CENTER);
    image(b2,x,y);
  }

  boolean Attack(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<130) {
      return true;
    } else {
      return false;
    }
  }
}
