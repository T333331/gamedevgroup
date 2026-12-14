// Diana Neal
class BossArm3 {
  int x, y, w, h, health;
PImage b3;
  BossArm3(int ax, int ay) {
    this.x = ax;
    this.y = ay;
    w = 50;
    h = 50;
    health = 5;
    b3 = loadImage("BD.png");
  }

  void display() {
    image(Indicator,850,50);
    imageMode(CENTER);
    image(b3,x,y);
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
