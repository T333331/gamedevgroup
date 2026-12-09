// Diana Neal
class Slinky {
  int x, y, w, h, health, speed=15;
  int actionLockCounter = 0;
  int gifcount = 0;
  int startTime = millis();
  int wait;
  //PImage e1;

  Slinky(int sx, int sy) {
    this.x = sx;
    this.y = sy;
    w = 50;
    h = 50;
    health = 3;
    //e1 = loadImage("Enemy.png");
  }

  void display() {
    if (gifcount<100) {
      imageMode(CENTER);
      image(Slinky, x, y);
      Slinky.play();
      gifcount++;
    } else {
      imageMode(CENTER);
      image(SlinkyAttack, x, y); 
      SlinkyAttack.play();
      //not super sure why this code didn't work, but it's probably because I didn't define the framecount like in the other code. 
    }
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

  public void moving() {
    actionLockCounter ++; //counts frame amount. 

    actionLockCounter ++;

    if (actionLockCounter == 220) { //frame count before it moves. 
      Random random = new Random();
      int i = random.nextInt(100)+1; //gets a random interger between 0 and 100. 

// moves around randomly almost every 4 seconds. 
// This holds the same problem as the Zorb.
      if (x<2300) { // tried to implement boundary code here but it didn't work. Please fix. 
        if (x>100) {
          if (i <=25) { 
            y=y-speed;
          }
          if (i>25 && i <=50) {
            y=y+speed;
          }
          if (i>50 && i <=75) {
            x=x-speed;
          }
          if (i>75 && i <100) {
            x=x+speed;
          }
          actionLockCounter = 0; //resets frames. 
        }
      }
    }
  }
  void attend() { // If you're Alan, ignore this. 
    wait = millis() + 5000;
    //waits before switching gifs, but I'd take this out and replace it with the doll code. Then add that if a specific gif is playing, it's attacking. 
  }
}
