class Beam {
  PImage tt1;
  int x,y,w,h,speed;
  float speedX, speedY;
  
  Beam(int beax, int beay) {
  this.x = beax;
  this.y = beay;
  w = 10;
  h = 10; 
  speed = 10; 
  
  }

void display() {
ellipse(x,y,50,50);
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
//look in the next class for the explaination. Other than that, it's just a moving enemy basically. 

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
  }
boolean isHit(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<=50) {
      return true;
    } else {
      return false;
    }
  }
}
