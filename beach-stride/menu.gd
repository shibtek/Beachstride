extends Control
var open = false;
var wait = false;
var aaaa = false;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	



func test() -> void:
	
	if(open == false and wait == false):
		wait = true;
		var test2=create_tween()
		test2.set_trans(Tween.TRANS_CUBIC)
		test2.set_ease(Tween.EASE_OUT)
		var x2 = position.x + 900
		$open.mouse_filter = Control.MOUSE_FILTER_IGNORE
		test2.tween_property(self, "position:x", x2, 1)
		await test2.finished
		$open.mouse_filter = Control.MOUSE_FILTER_STOP
		open = true;
		wait = false;
		
		return
		
	if(open==true  and wait == false):
		
		wait = true
		var test3 =create_tween()
		test3.set_trans(Tween.TRANS_CUBIC)
		test3.set_ease(Tween.EASE_OUT)
		var x3 = position.x - 900
		$open.mouse_filter = Control.MOUSE_FILTER_IGNORE
		test3.tween_property(self, "position:x", x3, 1)
		await test3.finished
		$open.mouse_filter = Control.MOUSE_FILTER_STOP
		open = false;
		wait = false;
		
		return
	
	


func _on_open_button_up() -> void:
	pass
	
