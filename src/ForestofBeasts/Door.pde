// Diana Neal
class Door {
  int x, y, w, h;
  PImage d1, d10;

  Door(int dx, int dy) {
    this.x = dx;
    this.y = dy;
    w = 50;
    h = 50;
    d1 = loadImage("Door (1).png");
    d10 = loadImage("Door (2).png");
  }

  void display() {
    if(open==false) {
    image(d1, x,y);} else {image(d10,x,y);}
  }
  
  boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<150) {
      return true;
    } else {
      return false;
    }
  }
  //this is just the rectangle that takes you to the next level. You can change the images if you'd like. 
}
