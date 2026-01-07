extends Node

var scene = null

func _ready():
  var main_scene = load("uid://ebvq2pf3sd18")
  change_scene(main_scene)
  
func change_scene(new_scene):
  if scene:
    scene.queue_free()
    
  var created_scene = new_scene.instantiate()
  
  scene = created_scene
  add_child(created_scene)
