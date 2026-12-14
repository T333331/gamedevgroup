// Diana Neal
class BossArm {
  int x, y, w, h, health;
  PImage b1;

  BossArm(int ax, int ay) {
    this.x = ax;
    this.y = ay;
    w = 50;
    h = 50;
    health = 5;
    b1= loadImage("BD.png");
  }

  void display() {
    imageMode(CENTER);
    image(Indicator, 600,50);
    image(b1,x,y);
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
