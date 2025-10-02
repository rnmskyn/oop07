class GameObject {
  String name;
  int posX;
  int posY;
  void despawn() {}
  GameObject(this.name, this.posX, this.posY);
}

abstract class DamageableObject extends GameObject {
  int maxHealth;
  int _health;
  bool isDead() {
    return true;
  }

  void takeDamage(int damage) {}
  void onKilled() {}
  DamageableObject(
    this.maxHealth,
    this._health,
    String name,
    int posX,
    int posY,
  ) : super(name, posX, posY);
}

class Player extends DamageableObject {
  int _score;
  int _livesRemaining;
  @override
  void onKilled() {}
  Player(
    this._score,
    this._livesRemaining,
    int maxHealth,
    int health,
    String name,
    int posX,
    int posY,
  ) : super(maxHealth, health, name, posX, posY);
}

enum Color { red, green, yellow }

class Monster extends DamageableObject {
  final int _threatLevel;
  Color _color;
  String makeNoise() {
    return "Rrrrr";
  }

  @override
  void onKilled() {
    super.onKilled();
  }

  Monster(
    this._threatLevel,
    this._color,
    int maxHealth,
    int health,
    String name,
    int posX,
    int posY,
  ) : super(maxHealth, health, name, posX, posY);
}
