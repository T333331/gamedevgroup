// Diana Neal
class FinalDoor {
  int x, y, w, h;
  PImage f1,d10;

  FinalDoor(int fx, int fy) {
    this.x = fx;
    this.y = fy;
    w = 50;
    h = 50;
    f1 = loadImage("Door (4).png");
    d10 = loadImage("Door (2).png");
  }

  void display() {
    if(open==false) {
    image(f1, x,y);} else {
    image(d10,x,y);}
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
