class_name Planet
extends Area2D

@export var body_radius: float = 65.0
@export var orbit_radius: float = 145.0
@export var capture_radius: float = 195.0
@export var primary_color: Color = Color(0.2, 0.55, 0.95, 1.0)
@export var glow_color: Color = Color(0.15, 0.8, 1.0, 0.25)
@export var orbit_line_color: Color = Color(0.3, 0.7, 1.0, 0.35)

var is_active_target: bool = true
var time_alive: float = 0.0
var move_amplitude: float = 0.0
var move_frequency: float = 1.0
var initial_x: float = 0.0

var occupied: bool = false
var collapse_progress: float = 0.0
var max_orbit_time: float = 3.0
var current_orbit_timer: float = 0.0

@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	add_to_group("Planets")
	initial_x = global_position.x
	var circle_shape: CircleShape2D = CircleShape2D.new()
	circle_shape.radius = capture_radius
	collision_shape.shape = circle_shape

func _process(delta: float) -> void:
	time_alive += delta
	if move_amplitude > 0.0:
		global_position.x = initial_x + sin(time_alive * move_frequency) * move_amplitude

	if occupied:
		current_orbit_timer += delta
		collapse_progress = clampf(current_
