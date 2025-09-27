extends CanvasLayer

@onready var count: Label = $count

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_count()
	
func start_count():
	for i in range(1,4):
		count.text = str(i)
		await get_tree().create_timer(1).timeout
	count.text = "GO!"
	await get_tree().create_timer(2).timeout
	count.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
