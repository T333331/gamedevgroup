class Boss {
  int x, y, hitsTaken;
  int attackRange = 220;
  int hitRange = 100;
  int playerAttackRange = 140;
  boolean defeated = false;
  long defeatedAt;
  long lastPlayerHitAt = -1000;

  Boss(int bx, int by) {
    x = bx;
    y = by;
  }

  void display() {
    if(bossv<3) {image(BI,x,y);}
    if (bosshealth>0) {
      image(ClumpoIdle, x, y);
    } else {
      image(ClumpoDefeat, x, y);
    }
  }


  boolean Attack(Player p) {
    float dis = dist(x, y, p.x, p.y);
    if (dis<200) {
      return true;
    } else {
      return false;
    }
  }

  boolean canBeHit(Player p) {
    return !defeated && dist(x, y, p.x, p.y) < playerAttackRange;
  }


  void takeHit() {
    if (defeated) {
      return;
    }

    hitsTaken++;
    if (hitsTaken >= 10) {
      defeated = true;
      defeatedAt = millis();
      ClumpoDefeat.play();
    }
  }
}
