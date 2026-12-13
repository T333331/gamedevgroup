class Boss {
  int x, y, hitsTaken;
  int attackRange = 220;
  int hitRange = 100;
  int playerAttackRange = 140;
  int defeatedAt;
  boolean defeated = false;

  Boss(int bx, int by) {
    x = bx;
    y = by;
  }

  void display(Player p) {
    pushStyle();
    imageMode(CENTER);
    if (defeated && millis() - defeatedAt >= 3000) {
      return;
    }
    if (defeated) {
      image (ClumpoDefeat, x, y);
    } else if (dist(x, y, p.x, p.y) < attackRange) {
      image(ClumpoAttack, x, y);
      ClumpoAttack.play();
    } else {
      image(ClumpoIdle, x, y);
      ClumpoIdle.play();
    }
    popStyle();
  }

  boolean hitsPlayer(Player p) {
    return dist(x, y, p.x, p.y) < hitRange;
  }

  boolean canBeHit(Player p) {
    return dist(x, y, p.x, p.y) < playerAttackRange;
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
