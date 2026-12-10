// Diana Neal
public class Zorb {
  int x, y, w, h, health, direction, speed = 30;
  int actionLockCounter = 0;
  boolean playerclose;
  boolean inrange;
  int attackDistance = 10;

  Zorb(int zstartx, int zstarty) {
    this.x = zstartx;
    this.y = zstarty;
    w = 50;
    h = 50;
    health = 1;
  }

  void display() {
    imageMode(CENTER);
    image(Jello, x, y);
    Jello.play();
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
  boolean Close(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<100) {
      return true;
    } else {
      return false;
    }
  } // I don't think this does anything? I might've put it in to make it faster when the player is near, but I didn't execute it. up to you to keep it in. 
  public void setAction () {

    actionLockCounter ++;

    if (actionLockCounter == 20) {
      //  moves randomly. Please find a way to stop it from moving out of the world boundaries.....
      Random random = new Random();
      int i = random.nextInt(100)+1;

// it doesn't check y, only x.
// Removed the old check logic
// actionlockcounter resets always at ==20

        if (i <=25) {
            y=y-speed;
          }
          if (i>25 && i <=50) {
            y=y+speed;
          }
          if (i>50 && i <=75) {
            x=x-speed;
          }
          if (i>75 && i <=100) {
            x=x+speed;
          }

x = constrain(x,100,2300);  
  y = constrain(y,100,2300); //Dont know the y values of the map, so adjust if needed, constrain might work

    actionLockCounter = 0; //resets frames. 

    }
  }
}
