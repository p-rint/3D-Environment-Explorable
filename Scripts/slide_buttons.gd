extends Control

@onready var UI: CanvasLayer = $".."
@onready var sidebar: PanelContainer = $"../Sidebar"

var terrainText = [
	"BTrwfjijri",
 	"Bnefruwjojo",
	"rfbwvnrnfv"
	]

var grassText = [
	"Model some grass blades in blender",
 	"Add your terrain/plane to your scene in a static body",
	"Click on the mesh, and click on turn into collision shape.",
	"Add a MultiMeshInstance3d to the static body, give it a new multimesh, and give it your grass mesh",
	"Enter the Multimesh Settings panel!!",
	"Set the floor mesh to your terrain, add some randomness, and add a bunch of instances!!!",
	""
	]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_terrain_button_up() -> void:
	sidebar.hide()
	UI.curSlideArray = terrainText
	UI.showSlide()


func _on_grass_button_up() -> void:
	sidebar.hide()
	UI.curSlideArray = grassText
	UI.showSlide()
