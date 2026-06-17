extends Node

const PLAYER_SPEED: float = 150.0
const PLAYER_HEALTH: int = 100
const PLAYER_ATTACK_DAMAGE: int = 25
const PLAYER_ATTACK_DURATION: float = 0.8
const PLAYER_HURT_DURATION: float = 0.5
const PLAYER_ATTACK_COOLDOWN: float = 0.4
const PLAYER_FOLLOW_RANGE: float = 200.0

const ENEMY_SPEED: float = 80.0
const ENEMY_HEALTH: int = 60
const ENEMY_ATTACK_DAMAGE: int = 15
const ENEMY_ATTACK_RANGE: float = 50.0
const ENEMY_DETECTION_RANGE: float = 250.0
const ENEMY_PATROL_SPEED: float = 50.0
const ENEMY_CHASE_SPEED: float = 120.0
const ENEMY_ATTACK_COOLDOWN: float = 1.0
const ENEMY_HURT_DURATION: float = 0.4

const HITSTOP_DURATION: float = 0.06
const DAMAGE_FLASH_DURATION: float = 0.15
const SCREEN_SHAKE_DURATION: float = 0.25
const SCREEN_SHAKE_INTENSITY: float = 8.0

const LAYER_PLAYER: int = 1
const LAYER_ENEMY: int = 2
const LAYER_PLAYER_HITBOX: int = 3
const LAYER_PLAYER_HURTBOX: int = 4
const LAYER_ENEMY_HITBOX: int = 5
const LAYER_ENEMY_HURTBOX: int = 6
const LAYER_WALL: int = 7
