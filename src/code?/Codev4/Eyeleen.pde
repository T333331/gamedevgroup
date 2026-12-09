// Diana Neal
class Eyeleen {
  int x, y, w, h, health;
  boolean Attacking = false;
  //PImage e1;

  Eyeleen(int ex, int ey) {
    this.x = ex;
    this.y = ey;
    w = 50;
    h = 50;
    health = 2;
  }

  void display() {
    imageMode(CENTER);
    image(Eyeleen, x, y);
    Eyeleen.play();
  }

  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  }
  boolean Attack(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<120) {
      return true;
    } else {
      return false;
    }
  }
  boolean Attacking(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<500) {
      return true;
    } else {
      return false;
    } //if you're close enough, it sends out the little orange circles to hunt you down. 
  }
}
