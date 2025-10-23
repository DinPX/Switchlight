extends HBoxContainer

var now_value : float = 0.0
var max_value : float = 0.0


func _ready() -> void:
	var output = []
	OS.execute("brightnessctl", ["get"], true, output)
	now_value = float(output[0])
	OS.execute("brightnessctl", ["max"], true, output)
	max_value = float(output[0])


func _percent(value: float) -> float:
	return (value/max_value)*100


func _ten_percent(value: float) -> float:
	return 0.1 * value


func _on_Minus_pressed() -> void:
	now_value -= _ten_percent(max_value)
	if now_value <= _ten_percent(max_value): now_value = _ten_percent(max_value)
	else: OS.execute("brightnessctl", ["set" , String(_percent(now_value))+"%"])


func _on_Plus_pressed() -> void:
	now_value += _ten_percent(max_value)
	if now_value >= max_value: now_value = max_value
	else: OS.execute("brightnessctl", ["set" , String(_percent(now_value))+"%"])
