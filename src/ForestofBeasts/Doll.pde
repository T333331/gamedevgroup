// Diana Neal
class Doll {
  int x, y, w, h, health, gifscore =0;
  //PImage e1;

  Doll(int dox, int doy) {
    this.x = dox;
    this.y = doy;
    w = 50;
    h = 50;
    health = 3;
    //e1 = loadImage("Enemy.png");
  }

  void display() {
    if (gifscore<1) {
      if (frameCount <=400) {
        imageMode(CENTER);
        image(Doll, x, y);
        Doll.play();
      }
      if (frameCount>400) {
        imageMode (CENTER);
        image(DollX, x, y);
        DollX.play();
        gifscore++;//I actually forgot, this switches the gif every few seconds. This could be good for the other enemy on this floor, as when it switches gifs occasionally,
        //it could attack.
      }
    } else {imageMode (CENTER);
        image(DollX, x, y);
        DollX.play();}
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
}
