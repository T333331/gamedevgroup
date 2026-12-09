// Diana Neal
class Key {
  int x, y, w, h;
  PImage k1;

  Key(int ktx, int kty) {
    this.x = ktx;
    this.y = kty;
    w = 50;
    h = 50;
    k1 = loadImage("Key.png");
  }

  void display() {
    image(k1, x, y);
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<50) {
      return true;
    } else {
      return false;
    }
  }
}//code for the key that takes you to the next level. 
