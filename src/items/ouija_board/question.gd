class_name Question
extends Node

var label : Button
var question : String
var answer : String
var increas_aggro : float = 0
var answerpool : Array[String]

func _init(_question:String,_increas_aggro: float, _answerpool: Array[String]) -> void:
	question=_question
	increas_aggro=_increas_aggro
	answerpool=_answerpool
	set_random_answer()

func set_random_answer() -> void:
	randomize()
	answer = answerpool[randi() % answerpool.size()]
