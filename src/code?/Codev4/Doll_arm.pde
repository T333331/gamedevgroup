class Arm {;
  int x,y,w,h,speed;
  float speedX, speedY;
  
  Arm(int ax, int ay) {
  this.x = ax;
  this.y = ay;
  w = 10;
  h = 10; 
  speed = 10; 
  
  }

void display() {
  ellipse(x,y,50,50);
 imageMode(CENTER);
image(Arm,50,50);
}

void move() {

}

boolean isOffScreen() {
    if (y>height+50) {

      return true;
    } else {
      return false;
    }
  }
 public void move_randomly() {


    if (abs(x - p1.x) < abs(y - p1.y )){
      if (y<p1.y) {
        speedX = 0;
        speedY = 2;
      } else {
        speedX = 0;
        speedY = -2;
      }
    } else {
      if (x<p1.x) {
        speedX = 2;
        speedY = 0;
      } else {
        speedX = -2;
        speedY = 0;
      }
    }

    x+=speedX;
    y+=speedY;
  } //same as bug class. 
boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<=50) {
      return true;
    } else {
      return false;
    }
  }
  boolean Attack(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<65){
      return true;
    } else {
      return false;
    }
  }
}
