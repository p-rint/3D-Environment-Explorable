extends CanvasLayer

@onready var Main: Node3D = $".."
@onready var SlideButtons: Control = $SlideButtons

@onready var LButton: Button = $SlideButtons/Left
@onready var RButton: Button = $SlideButtons/Right
@onready var SNumberLabel: Label = $SlideButtons/Number
@onready var Stextbox: Label = $SlideButtons/Textbox


var curSlide = 0
var curSlideArray : Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	#LButton.connect(pressedL())
	#RButton.connect(pressedR())
	curSlideArray = SlideButtons.terrainText
	showSlide()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func pressedL() -> void:
	if curSlide > 0:
		curSlide -= 1
	showSlide()

func pressedR() -> void:
	if curSlideArray.size() - 1 > curSlide:
		curSlide += 1
	showSlide()


func showSlide() -> void:
	SNumberLabel.text = str(curSlide)
	Stextbox.text = curSlideArray[curSlide]
