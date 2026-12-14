//import processing.sound.SoundFile;
import java.util.Random;
// Zoe Abraham

import gifAnimation.*; // why is this here? For later reference, of course.
//import processing.sound.*;
//SoundFile file;
char starting = 's'; //this literally does nothing escept for the start screen.
int lootcount, healthcount, defcount, edrop, time, time2, health, lvl1score=0, lvl3score= 0, hitscore, hitonce = 0, keyscore = 0, keyinv = 0; // so many scores...
public int  lvl2score =0;
public int framepassed = frameCount + 0;
public int cooldowns;
int levelnum = 1; // The only thing keeping the levels together
long nowhit, lasthit, cooldown=3000, nowdead, lastdead, deathcooldown =3000; //slight cooldown after you get hit. You can change this if you'd like.
int keyscore2 = 0, keyscore3 = 0;
int dmgX = 0, defX = 0;
PImage End;
public int timer, ba1health = 30;
public int ba2health = 30;
public int ba3health =30;
int seconds = millis() + 1000;
public int bossv = 0;
PImage Victory, Indicator, BI;
ArrayList<Skull> skulls = new ArrayList<Skull>();
ArrayList<BossArm> ba1 = new ArrayList<BossArm>();
ArrayList<BossArm2> ba2 = new ArrayList<BossArm2>();
ArrayList<BossArm3> ba3 = new ArrayList<BossArm3>();
ArrayList<Loot> loots = new ArrayList<Loot>(); // Arraylist number one.
ArrayList<Door> doors = new ArrayList<Door>(); // Arraylist number two.
ArrayList<Arm> arms = new ArrayList<Arm>(); // Arraylist number two.
ArrayList<FinalDoor> finaldoors = new ArrayList<FinalDoor>(); // Arraylist number three.
ArrayList<Gate> gates = new ArrayList<Gate>(); // Arraylist number four.
ArrayList<Zorb> zorbs = new ArrayList<Zorb>(); //Arraylist number five.
ArrayList<Bug> bugs = new ArrayList<Bug>(); // Arraylist number six.
ArrayList<Doll> dolls = new ArrayList<Doll>(); // Arraylist number seven.
ArrayList<Slinky> slinkys = new ArrayList<Slinky>(); // Arraylist number eight.
ArrayList<Chompy> chompys = new ArrayList<Chompy>(); //Arraylist
ArrayList<Eyeleen> eyeleens = new ArrayList<Eyeleen>(); // arraylist
ArrayList<HP> hps = new ArrayList<HP>(); // Some way to heal.
ArrayList<Key> keys = new ArrayList<Key>();
ArrayList<Beam> beams = new ArrayList<Beam>();
ArrayList<Boss> bosses = new ArrayList<Boss>();
ArrayList<DEF> defs = new ArrayList<DEF>();//A way to get to the next level.
PImage inv, loot, gem, hp, inv3, inv4, healthy, screen, tg, cg, lg, invulnerable, damage; //basic images and background stuff
int WorldW = 2400; //
int WorldH = 1400;  // Also another line that someone else did(Zoe).
int bhealth = 1, chealth =2, dohealth = 3, ehealth = 2, shealth = 3, zhealth =1; //enemy health
PImage bg;
public int bosshealth = 40;
public int attacking = millis() +1;
boolean Attackz() {
  nowhit = millis();
  if (nowhit > (lasthit+attacking)) {
    return true;
  } else {
    return false;
  }
}
boolean open=false;
int beamscore = 0; // this is the object that chases you in the second level. It makes sure there aren't too many at a time.
boolean spacepressed = false; // this checks if you press space (for attack)
Gif myAnimation; //All of these are animation links and they can be found later in the code and in the enemy classes.
Gif Bug;
Gif Jello;
Gif ClumpoIdle;
Gif ClumpoAttack;
Gif ClumpoDefeat;
Gif Chomp;
Gif SlinkyAttack;
Gif Doll;
Gif Arm;
Gif Eyeleen;
Gif Slinky;
Gif DollX;
Gif Minus;
Gif Left;
Gif Right;
Gif Up;
Gif Down;
Gif Leftslash;
Gif Downslash;
Gif Upslash;
Gif Rightslash;
Gif FlytrapAttack;
Gif Beams;
Player p1; //Player.
int CamX, CamY;

void setup() {
  if (levelnum==4) {
    ba1.add(new BossArm(500, 50));
    ba2.add(new BossArm2(1000, 750));
    ba3.add(new BossArm3(750, 50));
  }
  size(2400, 1400);
  bg = loadImage("level one background aaa (2).png"); //Zoe's backgrounds, just recolored for now
  tg = loadImage("level two background aaa (1).png"); //Recolor number one
  cg = loadImage("level three background aaa (3).png"); // recolor number 2
  lg = loadImage("level four background aaa.png");  // recolor number 3
  Indicator = loadImage("Indicator (1) (1).png");
  Victory = loadImage("Victory.png");
  invulnerable = loadImage("invulnerable.png");
  End = loadImage("ES (1).png");
  WorldW = bg.width; //random stuff Zoe put in
  WorldH = bg.height; //cont
  p1 = new Player(WorldW/ 2, WorldH /2); //cont
  println(bg.width, bg.height); //cont
  size(1200, 800); // Had to resize the image screen
  if (levelnum == 1) {
    zorbs.add(new Zorb(int(random(100, 2300)), int(random(200, 1250)))); //These few lines are for adding the first enemies!
    zorbs.add(new Zorb(int(random(100, 2300)), int(random(200, 1250)))); //cont
    zorbs.add(new Zorb(int(random(100, 2300)), int(random(200, 1250)))); //cont
    bugs.add(new Bug(int(random(100, 2300)), int(random(200, 1250)))); //cont
    bugs.add(new Bug(int(random(100, 2300)), int(random(200, 1250)))); //cont
  }
  Jello = new Gif(this, "Jello.gif"); //Defining the gifs.
  Chomp = new Gif(this, "Flytrap.gif");
  Bug = new Gif(this, "Bug (2).gif");
  Eyeleen = new Gif(this, "New Piskel (12).gif");
  Slinky = new Gif(this, "enemy 1 animated in 128 pixels.gif");
  doors.add(new Door(700, 50)); //adds a door to get to the next level.
  Doll = new Gif(this, "Doll (2).gif");
  DollX = new Gif(this, "DollIdle.gif");
  Right = new Gif(this, "sideway walk (right) in 128 pixels.gif");
  Left = new Gif(this, "sideway walk (left) in 128 pixels.gif");
  Up = new Gif(this, "Backward walk animated in 128 pixels.gif");
  Down = new Gif(this, "forward walk animated in 128 pixels.gif");
  Arm = new Gif(this, "Dollattack.gif");
  Upslash = new Gif(this, "front sword slash.gif");
  Minus = new Gif(this, "Hit (1).gif");
  Downslash = new Gif(this, "back sword slash.gif");
  Arm = new Gif(this, "Arms.gif");
  Rightslash = new Gif(this, "sideway sword slash (right) 128 pixels.gif");
  Leftslash = new Gif(this, "sideway sword slash (left).gif");
  FlytrapAttack = new Gif(this, "FlytrapA.gif");
  SlinkyAttack = new Gif(this, "enemy 1 animated in 128 pixels (1).gif");
  ClumpoIdle = new Gif(this, "Clumpo.gif");
  //ClumpoAttack = new Gif(this, "ClumpoAttack.gif");
  //ClumpoDefeat = new Gif(this, "ClumpoDefeat.gif");
  Beams = new Gif(this, "RolllingEyeF (1).gif");
  lootcount = 0; //these count stuff for items.
  healthcount = 0;
  defcount = 0;
  edrop = 0;
  health = 5; //health.
  time = 0; //sets time for cooldown
  loot = loadImage("New Piskel (13).png"); //loads a few images.
  screen = loadImage("Start (1) (1).png");
  healthy = loadImage("health (1).png");
  hp = loadImage("HP.png");
  gem = loadImage("Shield.png");
  invulnerable = loadImage("invulnerable.png");
  damage = loadImage("damage.png");
  BI = loadImage("BInvulnerable.png");
  //file = new SoundFile(this, "BG.mp3.mp3");
  //  file.loop();
  textSize(38); //this can probably be taken out?
} // end of void setup



void draw() {



  if (levelnum==5) {
    image(End, width/2, height/2);
  }
  if (levelnum==6) {
    image(Victory, width/2, height/2);
  }
  if (levelnum<5) {
    if (frameCount > 600) {
      frameCount = 0; //resets frames when 10 seconds have passed.
    }

    // base for the hit cooldown.
    if ( millis() > time ) {
      time = millis() + 2000;
      hitscore = 0;
    }
    if (keyscore == 0) {
      if (lvl1score == 5) {
        keys.add(new Key(750, 300));
        keyscore ++;
        // adds a key and changes the level.
      }
    }
    if (keyscore2 ==0) {
      if (lvl2score ==5) {
        keys.add(new Key(1500, 200));
        keyscore2++;
        // adds a key and changes the level.
      }
    }
    if (keyscore3 ==0) {
      if (lvl3score ==6) {
        keys.add(new Key(500, 250));
        keyscore3++;
        // adds a key and changes the level.
      }
    }
    if (health==0) {
      println(health);
      levelnum=5;
    }
    if (bossv==4) {
      levelnum=6;
    }

    switch (starting) {
    case 's':
      image(screen, 0, 0);
      label("SPACE TO START.");
      break;
    case'1':
      gameplay();
      break;
    }
    if (levelnum ==2) {
      for (int i = 0; i < beams.size(); i++) {
        Beam ba = beams.get(i);
        ba.display();
        ba.move_randomly();
        if (ba.isHit(p1) == true) {
          health--;
        }
      }
    }
    //spawns in stuff to chase player only on level two. This can maybe go in the keypressed like the others?
  }
} //end of void draw

void keyPressed() {
  if (levelnum<5) {
    if (starting == 's' && key == ' ') {
      starting = '1'; //switches start screen.
    }
    if (keyCode == ' ') {
      spacepressed = true;
    } //relays spacepressed as true if you're pressing space.


    if (levelnum ==1) { //spawns in the level one enemies and spawns items in when they die.
      for (int i = 0; i < zorbs.size(); i++) {
        Zorb z = zorbs.get(i);
        z.display();
        z.setAction();
        if (z.Attack(p1)) {
          if (keyCode == ' ') {
      imageMode(CORNER);
      image(Minus,z.x,z.y);
      Minus.play();
            zorbs.remove(z);
            lvl1score +=1;
            if (random(4)<2) {
              hps.add(new HP(z.x, z.y));
            }
          }
        }
      }
      for (int i = 0; i < bugs.size(); i++) {
        Bug b = bugs.get(i);
        b.display();
        b.move_randomly();
        if (b.Attack(p1)) {
          if (keyCode == ' ') {
            imageMode(CORNER);
      image(Minus,b.x,b.y);
      Minus.play();
            bugs.remove(b);
            lvl1score +=1;
            if (random(4)<2) {
              loots.add(new Loot(b.x, b.y));
            }
          }
        }
      }
    }

    if (levelnum ==2) {//spawns in the level two enemies and (maybe?) spawns items in when they die. Items might need to be fixed for level two and three.
      for (int i = 0; i < chompys.size(); i++) {
        Chompy c = chompys.get(i);
        c.Attacking(p1);
        if (c.Attack(p1)) {
          if (keyCode == ' ') {
            imageMode(CORNER);
      image(Minus,c.x,c.y);
      Minus.play();
            if (dmgX>0) {
              chealth -=2;
              println("dmg boost for hit");
              dmgX--;
            } else {
              chealth --;
              println("no item used for the hit");
            }
            if (chealth == 0) {
              chompys.remove(c);
              chealth = 2;
              lvl2score +=1;
              if (random(4) <2) {
                loots.add(new Loot(c.x, c.y));
              }
            }
          }
        }
      }
      for (int i = 0; i < eyeleens.size(); i++) {
        Eyeleen e = eyeleens.get(i);
        e.display();
        if (e.Attack(p1)) {
          if (keyCode == ' ') {
            imageMode(CORNER);
      image(Minus,e.x,e.y);
      Minus.play();
            if (dmgX>0) {
              ehealth -=2;
              println("dmg boost for hit");
              dmgX--;
            } else {
              ehealth --;
              println("no item used for the hit");
            }
            if (ehealth == 0) {
              eyeleens.remove(e);
              lvl2score +=1;
              ehealth = 2;
              if (random(4) <2) {
                defs.add(new DEF(e.x, e.y));
              }
            }
          }
        }
        if (beamscore <1) {
          if (e.Attacking(p1)) {
            beams.add(new Beam(e.x, e.y));
            beamscore ++;
          }
        } //adds a circle if the player is close enough (more in its class)
      }
    }


    if (levelnum ==3) {//spawns in the level three enemies and (maybe?) spawns items in when they die. Items might need to be fixed for level two and three.
      for (int i = 0; i < slinkys.size(); i++) {
        Slinky s = slinkys.get(i);
        s.display();
        s.moving();
        if (s.Attack(p1)) {
          if (keyCode == ' ') {
      image(Minus,s.x,s.y);
      Minus.play();
            if (dmgX>0) {
              shealth -=2;
              println("dmg boost for hit");
              dmgX--;
            } else {
              shealth --;
              println("no item used for the hit");
            }
            if (shealth ==0) {
              slinkys.remove(s);
              shealth = 4;
              lvl3score +=1;
              if (random(4)<2) {
                hps.add(new HP(s.x, s.y));
              }
            }
          }
        }
      }
      for (int i = 0; i < dolls.size(); i++) {
        Doll dol = dolls.get(i);
        dol.display();
        if (dol.Attack(p1)) {
          if (keyCode == ' ') {
      image(Minus,dol.x,dol.y);
      Minus.play();
            if (dmgX>0) {
              dohealth -=2;
              println("dmg boost for hit");
              dmgX--;
            } else {
              dohealth --;
              println("no item used for the hit");
            }
            if (dohealth == 0) {
              dolls.remove(dol);
              dohealth =4;
              lvl3score +=1;
              if (random(4)<2) {
                defs.add(new DEF(dol.x, dol.y));
              }
            }
          }
        }
      }
      for (int i = 0; i < arms.size(); i++) { //arms for the little brain looking creature. It's like the circles in level two.
        Arm a = arms.get(i);
        a.display();
        if (a.Attack(p1)) {
          if (keyCode == ' ') {
            arms.remove(a);
          }
        }
      }
    }
    if (levelnum ==4) {
      for (int i = 0; i < bosses.size(); i++) {
        Boss bo = bosses.get(i);
        bo.display();
      }
    }


    if (key == 'a') { //if you press this, it becomes the last direction you faced and you move in that direction.
      p1.isMovingLeft = true;
      p1.leftmoving = true;
      Left.play();
      p1.lastdirleft = true;
      p1.lastdirright = false;
      p1.lastdirup = false;
      p1.lastdirdown = false;
    }
    if (key == 'd') {//if you press this, it becomes the last direction you faced and you move in that direction.
      p1.isMovingRight = true;
      p1.rightmoving = true;
      Right.play();
      p1.lastdirleft = false;
      p1.lastdirright = true;
      p1.lastdirup = false;
      p1.lastdirdown = false;
    }
    if (key == 'w') {//if you press this, it becomes the last direction you faced and you move in that direction.
      Up.play();
      p1.isMovingUp = true;
      p1.upmoving = true;
      p1.lastdirleft = false;
      p1.lastdirright = false;
      p1.lastdirup = true;
      p1.lastdirdown = false;
    }
    if (key == 's') {//if you press this, it becomes the last direction you faced and you move in that direction.
      Down.play();
      p1.isMovingDown = true;
      p1.downmoving = true;
      p1.lastdirleft = false;
      p1.lastdirright = false;
      p1.lastdirup = false;
      p1.lastdirdown = true;
    }
    if (key == 'l' || key == 'L') { //feel free to change the keybinds for using items.
      println("lootcount: " + lootcount);
      if (lootcount>0) {
        lootcount--;
        dmgX++;
        println("dmg item used");
      }
    } //key for using items. This one doesn't really do anything, but it could increase damage and all you'd have to do is add a couple lines in enemy level 2 and 3's code.
    if (key == 'p' || key == 'P') {
      if (healthcount>0) {
        if (health<5) {
          health++;
          healthcount--;
          println("health item used");
        }
      }
    } //uses health potion to increase health. This one works.
    if (key == 'g' || key == 'g') {
      if (defcount>0) {
        defcount--;
        defX ++;
        println("defense item used");
      }
    }
  }
} //same with loot; its supposed to block a hit. Use just a couple code lines to define it.

void keyReleased() {
  if (levelnum<5) {
    //tells if you stopped pressing space.
    if (keyCode == ' ') {
      spacepressed = false;
      println(spacepressed);
    }

    if (key == 'a') { //stops moving in that direction and stops the gif.
      p1.isMovingLeft = false;
      p1.leftmoving = false;
      Left.stop();
    }
    if (key == 'd') {//stops moving in that direction and stops the gif.
      p1.isMovingRight = false;
      p1.rightmoving = false;
      Right.stop();
    }
    if (key == 'w') {//stops moving in that direction and stops the gif.
      p1.isMovingUp = false;
      p1.upmoving = false;
      Up.stop();
    }
    if (key == 's') {//stops moving in that direction and stops the gif.
      p1.isMovingDown = false;
      p1.downmoving = false;
      Down.stop();
    }
  }
}
void label(String message) {
  fill(0);
  text(message, 480, 770); //for start screen
}

void gameplay() {
  if (levelnum<5) {
    CamX= p1.x - width / 2;
    CamY= p1.y - height / 2;  // make it so that player is in the center of the screen

    CamX = constrain(CamX, 0, WorldW - width);
    CamY = constrain(CamY, 0, WorldH - height); // Keeps the camera only showing whats inside the world
    // constrain used to ensure that value dosent exceed max and minimum - got the description from processing.org

    //  background(bg);
    translate(-CamX, -CamY); // slide the world oposite to the camera(Cam) movement so the the player seems to move along the world
    //just check processing.org- the description for translate is rlly long.

    //drawGrid(); // only here to ensure the camera is actually scrolling- remove this once we have a background in place.
    imageMode(CORNER);
    if (levelnum == 1) {
      image(bg, 0, 0);
    } //fills a background for a level.
    if (levelnum==2) {
      open=false;
      image(tg, 0, 0);
      for (int i = 0; i < hps.size(); i++) {
        HP h = hps.get(i);
        hps.remove(h);
      } //fills background and removes items if they weren't picked up.
      for (int i = 0; i < defs.size(); i++) {
        DEF de = defs.get(i);
        defs.remove(de);
        defs.add(de);
      }//fills background and removes items if they weren't picked up.
      for (int i = 0; i < loots.size(); i++) {
        Loot l = loots.get(i);
        loots.remove(l);
        loots.add(l);
      }//fills background and removes items if they weren't picked up.
    }
    if (levelnum==3) {
      image(cg, 0, 0);
      for (int i = 0; i < hps.size(); i++) {
        HP h = hps.get(i);
        hps.remove(h);
        hps.add(h);
        open=false;
      }//fills background and removes items if they weren't picked up.
      for (int i = 0; i < defs.size(); i++) {
        DEF de = defs.get(i);
        defs.remove(de);
        defs.add(de);
      }//fills background and removes items if they weren't picked up.
      for (int i = 0; i < loots.size(); i++) {
        Loot l = loots.get(i);
        loots.remove(l);
      }//fills background and removes items if they weren't picked up.
    }
    if (levelnum==4) {
      image(lg, 0, 0);
      for (int i = 0; i < hps.size(); i++) {
        HP h = hps.get(i);
        hps.remove(h);
      }//fills background and removes items if they weren't picked up.
      for (int i = 0; i < defs.size(); i++) {
        DEF de = defs.get(i);
        defs.remove(de);
      }//fills background and removes items if they weren't picked up.
      for (int i = 0; i < loots.size(); i++) {
        Loot l = loots.get(i);
        loots.remove(l);
      }//fills background and removes items if they weren't picked up.
    }
    p1.display(); // Do not remove this this is actually for drawing the player on the screen
    p1.move(); //basic player stuff.
    p1.update();
    if (dmgX>0) {
      p1.dmgeffect();
    } //effect to show the item is in working
    if (defX>0) {
      p1.defeffect();
    } // effect to show the item is working

    noCursor(); //hides cursor.
    for (int i = 0; i < loots.size(); i++) {
      Loot t = loots.get(i);
      t.display();
      if (t.isHit(p1)) {
        if (lootcount<4) {
          lootcount++;
          loots.remove(t);
          edrop=0;
        }
      } //adds an item if conditions are met and defines it being hit by the player.
    }
    if (levelnum ==1) {
      for (int i = 0; i < zorbs.size(); i++) { //spawns in level one enemy and defines hit parameters.
        Zorb z = zorbs.get(i);
        z.display();
        z.setAction();
        if (z.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
      }
      for (int i = 0; i < bugs.size(); i++) {//spawns in level one enemy and defines hit parameters.
        Bug b = bugs.get(i);
        b.display();
        b.move_randomly();
        if (b.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
      }
    }
    for (int i = 0; i < doors.size(); i++) {//adds a door on level 1, removes it on 2, and adds all the enemies and doors.
      Door d = doors.get(i);
      d.display();
      if (d.isHit(p1)) {
        if (lvl1score == 6) {
          levelnum =2;
          eyeleens.add(new Eyeleen(int(random(100, 2300)), int(random(200, 1250))));
          chompys.add(new Chompy(int(random(100, 2300)), int(random(200, 1250))));
          chompys.add(new Chompy(int(random(100, 2300)), int(random(200, 1250))));
          eyeleens.add(new Eyeleen(int(random(100, 2300)), int(random(200, 1250))));
          chompys.add(new Chompy(int(random(100, 2300)), int(random(200, 1250))));
          doors.remove(d);
          hitonce = 0;
          gates.add(new Gate(1400, 50));
        }
      }
    }
    for (int i = 0; i < gates.size(); i++) { //adds a door on level 2, removes it on 3, and adds all the enemies and doors.
      Gate g = gates.get(i);
      g.display();
      if (g.isHit(p1)) {
        if (lvl2score == 6) {
          levelnum =3;
          frameCount = 0;
          gates.remove(g);
          dolls.add(new Doll(int(random(100, 2300)), int(random(200, 1250))));
          dolls.add(new Doll(int(random(100, 2300)), int(random(200, 1250))));
          dolls.add(new Doll(int(random(100, 2300)), int(random(200, 1250))));
          slinkys.add(new Slinky(int(random(100, 2300)), int(random(200, 1250))));
          slinkys.add(new Slinky(int(random(100, 2300)), int(random(200, 1250))));
          slinkys.add(new Slinky(int(random(100, 2300)), int(random(200, 1250))));
          arms.add(new Arm(int(random(100, 2300)), int(random(200, 1250))));
          arms.add(new Arm(int(random(100, 2300)), int(random(200, 1250))));
          arms.add(new Arm(int(random(100, 2300)), int(random(200, 1250))));
          finaldoors.add(new FinalDoor(500, 50));
        }
      }
    }

    for (int i = 0; i < finaldoors.size(); i++) { //defines the door that leads to level 4.
      FinalDoor f = finaldoors.get(i);
      f.display();
      if (f.isHit(p1)) {
        if (lvl3score == 7) {
          levelnum = 4;
          finaldoors.remove(f);
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
          bosses.add(new Boss(2000, 500));

          imageMode(CENTER);
          image(Indicator, 350, 740);
          ba1.add(new BossArm(500, 50));
          ba2.add(new BossArm2(1000, 1050));
          ba3.add(new BossArm3(750, 50));
          ClumpoIdle.play();
        }
      }
    }
    if (levelnum==4) {
      for (int i = 0; i < skulls.size(); i++) {//spawns in level one enemy and defines hit parameters.
        Skull s = skulls.get(i);
        s.display();
        s.move_randomly();
        if (s.isHit(p1)) {
          health--;
          skulls.remove(s);
          skulls.add(new Skull(int(random(100, 2300)), int(random(200, 1250))));
        }
      }
      for (int i = 0; i < ba1.size(); i++) { //defines the defense item.
        BossArm ba1s = ba1.get(i);
        ba1s.display();
        if (ba1s.Attack(p1)) {
          if (spacepressed) {
            image(Minus,ba1s.x,ba1s.y);
      Minus.play();
            ba1health --;
          }
        }
        if (ba1health ==0) {
          ba1.remove(ba1s);
          bossv++;
        }
      }
      for (int i = 0; i < ba2.size(); i++) { //defines the defense item.
        BossArm2 ba2s = ba2.get(i);
        ba2s.display();
        if (ba2s.Attack(p1)) {
          if (spacepressed) {
            image(Minus,ba2s.x,ba2s.y);
      Minus.play();
            ba2health --;
          }
        }
        if (ba2health ==0) {
          ba2.remove(ba2s);
          bossv++;
        }
      }
      for (int i = 0; i < ba3.size(); i++) { //defines the defense item.
        BossArm3 ba3s = ba3.get(i);
        ba3s.display();
        if (ba3s.Attack(p1)) {
          if (spacepressed) {
            image(Minus,ba3s.x,ba3s.y);
      Minus.play();
            ba3health --;
          }
        }
        if (ba3health ==0) {
          ba3.remove(ba3s);
          bossv++;
        }
      }
    }
    if (levelnum ==2) {
      for (int i = 0; i < beams.size(); i++) { //circle that follows you in level two. Add a hit cooldown to this too maybe?
        Beam ba = beams.get(i);
        ba.display();
        ba.move_randomly();
        if (ba.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            beams.remove(ba);
            health--;
            beamscore --;
          }
        }
      }
      for (int i = 0; i < chompys.size(); i++) {//adds plant enemy and removes health if hit.
        Chompy c = chompys.get(i);
        c.Attacking(p1);
        if (c.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
        if (c.Attacking(p1)) {//adds plant enemy , cooldown might not work?/
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health -=2;
              lasthit = nowhit;
            }
          }
        }
      }

      for (int i = 0; i < eyeleens.size(); i++) { //adds the eye enemy in level 3.
        Eyeleen e = eyeleens.get(i);
        e.display();
        if (e.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
      }
    }

    if (levelnum ==3) {
      for (int i = 0; i < arms.size(); i++) { //you might be able to combine this with the arm code below?
        Arm a = arms.get(i);
        a.display();
        a.move_randomly();
        if (a.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            health--;
            arms.remove(a);
          }
        }
      }
      for (int i = 0; i < slinkys.size(); i++) { // adds the red enemy in level 3.
        Slinky s = slinkys.get(i);
        s.display();
        s.moving();
        if (s.isHit(p1)) {
          if (frameCount > 300) {
            if (defX>0) {
              defX--;
              println("block lost");
            } else {
              nowhit = millis();
              if (nowhit > (lasthit+cooldown)) {
                health --;
                lasthit = nowhit;
              }
            }
          }
        }
      }

      for (int i = 0; i < dolls.size(); i++) { //adds the brain enemy in level 3.
        Doll dol = dolls.get(i);
        dol.display();
        if (dol.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
      }
      for (int i = 0; i < arms.size(); i++) { //gets the arm for the brain creature on level 3. The cooldown might work, not sure.
        Arm a = arms.get(i);
        a.display();
        if (a.isHit(p1)) {
          if (defX>0) {
            defX--;
            println("block lost");
          } else {
            nowhit = millis();
            if (nowhit > (lasthit+cooldown)) {
              health --;
              lasthit = nowhit;
            }
          }
        }
      }
    }
    if (levelnum ==4) {
      for (int i = 0; i < bosses.size(); i++) { //defines the defense item.
        Boss bo = bosses.get(i);
        bo.display();
        if (bo.Attack(p1)) {
          if (spacepressed) {
            if (bossv==3) {
              image(Minus,bo.x,bo.y);
      Minus.play();
              bosshealth--;
              println(bosshealth);
            } else {
              imageMode(CENTER);
              image(BI, bo.x, bo.y);
            }
            if (bosshealth==0) {
              bossv++;
            }
          }
        }
      }
    }
    for (int i = 0; i < defs.size(); i++) { //defines the defense item.
      DEF de = defs.get(i);
      de.display();
      if (de.isHit(p1)) {
        if (defcount<4) {
          defcount++;
          defs.remove(de);
          edrop = 0;
        }
      }
    }

    for (int i = 0; i < hps.size(); i++) { //defines the HP item.
      HP h = hps.get(i);
      h.display();
      if (h.isHit(p1)) {
        if (healthcount<4) {
          healthcount++;
          hps.remove(h);
          edrop = 0;
        }
      }
    }
    for (int i = 0; i < keys.size(); i++) { //gets a key at the end of the level, and takes it away when its hit.
      Key k = keys.get(i);
      k.display();
      if (k.isHit(p1)) {
        open=true;
        if (levelnum ==1) {
          keys.remove(k);
          keyinv =1;
          lvl1score =6;
        }
        if (levelnum ==2) {
          keys.remove(k);
          lvl2score ++;
          println(open);
        }
        if (levelnum ==3) {
          keys.remove(k);
          lvl3score ++;
        }
      }
    }
  }

  pushMatrix();
  resetMatrix();   // ignore the camera translate so coordinates are screen-based

  //everything here is just a way to keep items in check.

  if (levelnum<5) {
    if (defcount>=1) {
      //image(gem, 400, 475);
      image(gem, 50, 740);
      edrop = 0;
    }
    if (defcount>=2) {
      //image(gem, 425, 475);  im changing the coordinates so they appear in the bootom left, the original coordinates will still be here, but they will be commmented out
      image(gem, 75, 740);
      edrop = 0;
    }
    if (defcount>=3) {
      //image(gem, 450, 475);
      image(gem, 100, 740);
      edrop = 0;
    }
    if (defcount>=4) {
      //image(gem, 475, 475);
      image(gem, 125, 740);
      edrop = 0;
    }
    if (lootcount>=1) {
      image(loot, 150, 740);
      edrop = 0;
    }
    if (lootcount>=2) {
      image(loot, 175, 740);
      edrop = 0;
    }
    if (lootcount>=3) {
      image(loot, 200, 740);
      edrop = 0;
    }
    if (lootcount>=4) {
      image(loot, 225, 740);
      edrop = 0;
    }
    text(""+health, 50, 50);
    textSize(15);
    text("Press: G for Defense, L for damage, P for health", 50, 710);

    if (healthcount>=1) {
      image(hp, 250, 740);
      edrop = 0;
    }
    if (healthcount>=2) {
      image(hp, 275, 740);
      edrop = 0;
    }
    if (healthcount>=3) {
      image(hp, 300, 740);
      edrop = 0;
    }
    if (healthcount>=4) {
      image(hp, 325, 740);
      edrop = 0;
    }
    popMatrix();
  }
}

void drawHUF(String roomName) {
  label(roomName + " |");
}// for the start screen.
