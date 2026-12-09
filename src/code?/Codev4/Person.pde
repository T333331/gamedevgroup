//I'll explain this is person instead... 
import gifAnimation.*;
class Player {
  Gif myAnimation;
  int x, y, w, h, health, speed;
  PImage p1, p2, p3, p4, p5, p6, p7, p8;
  boolean isMovingLeft;
  boolean isMovingRight;
  boolean isMovingUp;
  boolean isMovingDown;
  int walkscore = 0;
  boolean DirLeft = false;
  boolean DirRight = false;
  boolean DirUp = false;
  boolean DirDown = false;
  boolean lastdirleft = false;
  boolean lastdirright = false;
  boolean lastdirup = false;
  boolean lastdirdown = false;
  boolean rightmoving = false;
  boolean leftmoving = false;
  boolean downmoving = false;
  boolean upmoving = false;
  boolean moving = false;

  Player (int startX, int startY) {
    x= startX;
    y = startY; // the code wouldnt run without the startX and startY or smth // position
    w = 50;
    h = 50;
    speed = 4;
    health = 5;

    isMovingLeft = false;

    isMovingRight = false;

    isMovingUp = false;

    isMovingDown = false;

    speed = 10;
    p1 = loadImage("Sprite in 128 pixels.png");
    p5 = loadImage("Backward in 128 pixels.png");
    p6 = loadImage("forward in 128 pixels.png");
    p7 = loadImage("sideway stand(left) in 128 pixels.png");
    p8 = loadImage("sideway stand (right) in 128 pixels.png");
    //myAnimation = new Gif(this, "forwardwalk.gif");
    // TO DO: Link animation with movement and make sure it works inside of a class, make the person stop when no key is being pressed
  }

  void display() {
    pushStyle (); // svae the current settings imagemode being center
    imageMode (CENTER);// change only the player
    if (walkscore == 0) {
      image(Right, x, y, w = 128, h = 128);
    }
    if (walkscore == 1) {
      image(Left, x, y, w = 128, h = 128);
    }
    if (walkscore == 2) {
      image(Up, x, y, w = 128, h = 128);
    }
    if (walkscore == 3) {
      image(Down, x, y, w = 128, h = 128);
    }
    if (walkscore == 4) {
      image(p5, x, y, w = 128, h = 128);
    }
    if (walkscore == 5) {
      image(p6, x, y, w = 128, h = 128);
    }
    if (walkscore == 6) {
      image(p7, x, y, w = 128, h = 128);
    }
    if (walkscore == 7) {
      image(p8, x, y, w = 128, h = 128);
    }
    if (walkscore == 8) {
      image(Upslash, x, y, w = 128, h = 128);
    }
    if (walkscore == 9) {
      image(Downslash, x, y, w = 128, h = 128);
    }
    if (walkscore == 10) {
      image(Leftslash, x, y, w = 128, h = 128);
    }
    if (walkscore == 11) {
      image(Rightslash, x, y, w = 128, h = 128);
    }

    if (walkscore == 8) {
      image(p1, x, y, w = 128, h = 128);
    } // centers the image if you wanna adjust the sprite just change w and h
    popStyle();// make image mode corner again
  }
  void move() {
    if (isMovingLeft == true) {
      x -= speed;
      if (spacepressed == false) {
        walkscore = 1;
      }
      if (spacepressed) {
        walkscore = 10;
        imageMode(CENTER);
        Leftslash.play();
      }
    }
    if (isMovingLeft == false) {

      if (spacepressed == true) {if (lastdirleft == true) {
          println("not moving left but pressing space");
          walkscore = 10;
        imageMode(CENTER);
        Leftslash.play();
        }
      }
    }


    if (isMovingRight == true) {
      x += speed;
      walkscore = 0;
      if (spacepressed == false) {
        walkscore = 0;
      }
      if (spacepressed) {
        walkscore = 11;
        imageMode(CENTER);
        Rightslash.play();
      } 
    }

    if (isMovingRight == false) {

      if (spacepressed == true) {
        if (lastdirright == true) {
          println("not moving right but pressing space");
          walkscore = 11;
          imageMode(CENTER);
          Rightslash.play();
        }
      } 
    }


    if (isMovingUp == true) {
      y -= speed;
      walkscore = 2;
      if (spacepressed == false) {
        walkscore = 2;
      }
      if (spacepressed) {
        walkscore = 9;
        imageMode(CENTER);
        Upslash.play();
      }
    }
    if (isMovingUp == false) {

      if (spacepressed == true) {if (lastdirup == true) {
          println("not moving up but pressing space");
          walkscore = 9;
        imageMode(CENTER);
        Upslash.play();
        }
      }
    }


    if (isMovingDown == true) {
      y += speed;
      if (spacepressed == false) {
        walkscore = 3;
      }
      if (spacepressed) {
        walkscore = 8;
        imageMode(CENTER);
        Downslash.play();
      }
    }
    if (isMovingDown == false) {

      if (spacepressed == true) {if (lastdirdown == true) {
          println("not moving down but pressing space");
          walkscore = 8;
        imageMode(CENTER);
        Downslash.play();
        }
      }
    }
  }

  void attack() {
  }

  void fire() {
  }

  void update() {

    // keep the player in the worlds
    x = constrain(x, w/2, WorldW - w/2);
    y = constrain(y, h/2, WorldH - h/2);
  }
}
