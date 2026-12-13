class Boss {
  int x, y, health;
  int attackRange = 220;
  int hitRange = 100;
  int playerAttackRange = 140;

  Boss(int bx, int by) {
    x = bx;
    y = by;
    health = 8;
  }

  void display(Player p) {
    pushStyle();
    imageMode(CENTER);
    if (dist(x, y, p.x, p.y) < attackRange) {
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
}
