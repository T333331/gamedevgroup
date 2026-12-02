// Gideon Gordon
class Enemy {
  // Member Variables
  int x, y, w, h, health;
  PImage e1;
  boolean dead = false;

  // Attack variables
  int attackRange = 32;          // how close the player must be (pixels)
  int attackInterval = 2000;     // 2 seconds in milliseconds
  int hitboxDuration = 300;      // how long the hitbox stays visible (ms)
  int hitboxSize = 64;           // size of the hitbox square
  int damage = 1;

  int lastAttackTime = 0;
  int hitboxStartTime = 0;
  boolean hitboxActive = false;
  boolean damageDealt = false;   // makes sure one hitbox only hurts once

  // Constructor
  Enemy(int x, int y) {
    this.x = x;
    this.y = y;
    w = 50;
    h = 50;
    health = 3;
    e1 = loadImage("Jello.gif");
  }

  // Call this once per frame from your main sketch
  void update(Player p, ArrayList<Item> items) {
    if (health <= 0) death(items);
    if (dead) return;

    attack(p);
    display();
  }

  void display() {
    image(e1, x, y, w, h);
  }

  boolean isDead() {
    return dead;
  }

  void attack(Player p) {
    if (canStartAttack(p)) startHitbox();
    if (hitboxActive) updateHitbox(p);
  }

  // True if the player is close enough and the cooldown has passed
  boolean canStartAttack(Player p) {
    float d = dist(x + w/2, y + h/2, p.x + p.w/2, p.y + p.h/2);
    return !hitboxActive && d <= attackRange && millis() - lastAttackTime >= attackInterval;
  }

  void startHitbox() {
    hitboxActive = true;
    damageDealt = false;
    hitboxStartTime = millis();
    lastAttackTime = hitboxStartTime;
  }

  void updateHitbox(Player p) {
    // Hitbox is centered on the enemy
    float hx = x + w/2 - hitboxSize/2;
    float hy = y + h/2 - hitboxSize/2;

    // Draw it (remove this for an invisible hitbox)
    noFill();
    stroke(255, 0, 0);
    rect(hx, hy, hitboxSize, hitboxSize);

    if (!damageDealt && hitboxTouches(hx, hy, p)) {
      p.health -= damage;
      damageDealt = true;
    }

    // Turn the hitbox off after its duration
    if (millis() - hitboxStartTime >= hitboxDuration) {
      hitboxActive = false;
    }
  }

  // Rectangle-vs-rectangle collision with the player
  boolean hitboxTouches(float hx, float hy, Player p) {
    return hx < p.x + p.w && hx + hitboxSize > p.x &&
           hy < p.y + p.h && hy + hitboxSize > p.y;
  }

  void fire() {}
  void jump() {}

  void death(ArrayList<Item> items) {
    if (dead) return;
    dead = true;
    hitboxActive = false;

    // 1 in 5 chance to drop an item
    if (random(5) < 1) {
      items.add(new Item(x, y));
    }
  }
}
