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

  void display(Player p) {
    if (defeated && millis() - defeatedAt >= 3000) {
      return;
    }

    pushStyle();
    imageMode(CENTER);

    if (defeated) {
      image(ClumpoDefeat, x, y);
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
    if (defeated || dist(x, y, p.x, p.y) >= hitRange) {
      return false;
    }

    long now = millis();
    if (now - lastPlayerHitAt < 1000) {
      return false;
    }

    lastPlayerHitAt = now;
    return true;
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
