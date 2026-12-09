// Diana Neal
class Chompy {
  int x, y, w, h, health;

  Chompy(int cx, int cy) {
    this.x = cx;
    this.y = cy;
    w = 50;
    h = 50;
    health = 2;
  }

  void display() {
    
  }

  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<100) {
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
  boolean Attacking(Player p) { //it only attacks if you get close to it, so this is the code for that. 
    float dis = dist(x, y, p.x, p.y);
    if (dis<60) {
      imageMode(CENTER);
      image(FlytrapAttack,x,y);
      FlytrapAttack.play();
      return true;
    } else {
      imageMode(CENTER);
    image(Chomp,x,y);
    Chomp.play();
      return false;
    }
  }
}
