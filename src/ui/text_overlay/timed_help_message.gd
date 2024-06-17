class_name TimedHelpMessage

var message: HelpMessage
var next: float

func _init(_message: HelpMessage, _next: float) -> void:
    self.message = _message
    self.next = _next
