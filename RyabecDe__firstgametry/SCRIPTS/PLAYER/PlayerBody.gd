extends KinematicBody2D

var State_RightHand = null

# >> MOVEMENT

var Movement_Speed = 175
var Movement_Speed_now = Movement_Speed

# >> STATE
var State_HealthPoint = 100
var State_HealthPoint_now = State_HealthPoint
var State_HealthPoint_spend = 0.10
var State_HealthPoint_restore = 0.15

var State_ManaPoint = 100
var State_ManaPoint_now = State_ManaPoint
var State_ManaPoint_spend = 0.10
var State_ManaPoint_restore = 0.15

var State_StaminaPoint = 100
var State_StaminaPoint_now = State_StaminaPoint
var State_StaminaPoint_spend = 0.10
var State_StaminaPoint_restore = 0.15

var MovementVelocity = Vector2()

var State_Cadaver = false
var State_in_Animation = false
var State_Attacking = 1
var State_Choiced_Slot = 1

var Final_Damage = 10
var inventory = load("res://SCRIPTS/INVENTORY/Inventory.gd").new()



func _ready():
# warning-ignore:return_value_discarded
	Glb.PLAYER = self
	$BodySprite.connect("animation_finished", self, "_set_state_attacking")
	inventory.connect("inventory_changed", self, "_on_player_inventory_changed")
	if load("res://SCENES/PLAYER/inventory.tres"):
		inventory.set_items(load("res://SCENES/PLAYER/inventory.tres").get_items())
	$HotBarLayer/HotBar.set_slot(State_Choiced_Slot,3)
	#inventory.add_item("vexillary", 1)

func _physics_process(delta):
	for i in inventory.get_items():
		if i.InSlot == "Right Hand":
			State_RightHand = i
	if MovementVelocity.x>0:
			scale.x=scale.y
	if MovementVelocity.x<0:
			scale.x=-1*scale.y
	MovementVelocity.y += 1000*delta
	
	if not Input.is_action_pressed("ui_cancel"):
			$BarsLayer/Bars/CloseBar.visible = false
	if Input.is_action_just_pressed("ui_cancel"):
			$CloseTimer.start()
	if Input.is_key_pressed(KEY_ESCAPE):
			$BarsLayer/Bars/CloseBar.visible = true
			$BarsLayer/Bars/CloseBar.value =(($CloseTimer.wait_time - $CloseTimer.get_time_left())*100/$CloseTimer.wait_time)
			if $CloseTimer.get_time_left() == 0:
				get_tree().quit()
	
	if $HideTimer.get_time_left()==0 and not $HotBarLayer/HotBar.Hided:
		$HotBarLayer/HotBar.hide()
	if not is_dead():
		# >> ANIMATION
		if not is_in_state():
			if MovementVelocity.x == 0:
				play("idle")
			else:
				if MovementVelocity.x > 0 or MovementVelocity.x < 0:
					if MovementVelocity.x > 200 or MovementVelocity.x < -200:
						play("run")
					else:
						play("walk")
			if not is_on_ceiling() and not is_on_floor():
				if MovementVelocity.x > 200 or MovementVelocity.x < -200:
					if MovementVelocity.y > -200:
						play("jump_down_s")
					if MovementVelocity.y < 200:
						play("jump_up_s")
					if MovementVelocity.y < 200 and MovementVelocity.y >-200:
						play("jump_up")
				else:
					if MovementVelocity.y > 300:
						play("jump_down")
					if MovementVelocity.y < -300:
						play("jump_up")
					if MovementVelocity.y >-300 and MovementVelocity.y < 300:
						play("jump_up")
		if Input.is_action_just_pressed("ui_hit") and is_on_floor():
			var list = ["hit", "hit2"]
			if not is_in_state():
				play_in_state(list[randi()%list.size()])
		
		# >> MOVEMENT
		MovementVelocity.x = 0
		
		if Input.is_action_just_pressed("ui_up") and is_on_floor():
			MovementVelocity.y -= 450
		if Input.is_action_pressed("ui_right"):
			MovementVelocity.x += 1 * Movement_Speed_now
		if Input.is_action_pressed("ui_left"):
			MovementVelocity.x += -1 * Movement_Speed_now
		if Input.is_action_pressed("ui_run") and State_StaminaPoint_now > 0 and State_Attacking == 1:
			if int(MovementVelocity.x) != 0:
				State_StaminaPoint_now -= State_StaminaPoint_spend
				if State_StaminaPoint_now < 1:
					$BarsLayer/Bars/StaminaBar.value = 0.1
					Movement_Speed_now = Movement_Speed
				if State_StaminaPoint_now > 5:
					if MovementVelocity.x != 0 or MovementVelocity.y != 0:
						Movement_Speed_now = 2.3*Movement_Speed
		else:
			Movement_Speed_now = Movement_Speed
		if State_Attacking == 1:
			if $BodySprite.get_animation() == "hit" or $BodySprite.get_animation() == "hit2":
				if $BodySprite.get_frame() == 4:
					State_Attacking = 0
					for i in $HitArea.get_overlapping_areas():
						if "TargetArea" == str(i.name):
							i.get_parent().reduse_hp(5)
		if Input.is_action_pressed("ui_run") == false and Input.is_action_pressed("ui_hit") == false or MovementVelocity.x == 0:
			if State_StaminaPoint_now < State_StaminaPoint:
				State_StaminaPoint_now += State_StaminaPoint_restore
			if Movement_Speed != Movement_Speed_now:
				Movement_Speed_now = Movement_Speed
		
		if Input.is_key_pressed(KEY_I):
			
			get_tree().paused = true
			$InventoryGUI.appear()
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
	if is_dead():
		if not is_in_state():
			play("cadaver")
	
	MovementVelocity = move_and_slide(MovementVelocity, Vector2.UP)
	$BarsLayer/Bars/StaminaBar.value = (State_StaminaPoint_now*100/State_StaminaPoint)
	$BarsLayer/Bars/HealthBar.value = (State_HealthPoint_now*100/State_HealthPoint)

func _input(event):

	if $Camera2D.zoom.x > 0.4:
		if event is InputEventMouseButton:
			if event.button_index == BUTTON_WHEEL_UP:
				zoom_in()
		if Input.is_key_pressed(KEY_EQUAL):
			print("as")
			zoom_in()
	if $Camera2D.zoom.x < 2:
		if event is InputEventMouseButton:
			if event.button_index == BUTTON_WHEEL_DOWN:
				zoom_out()
		if Input.is_key_pressed(KEY_MINUS):
			zoom_out()
	if event is InputEventKey:
		var list = [KEY_1,KEY_2,KEY_3,KEY_4,KEY_5]
		if event.scancode in list:
			if $HotBarLayer/HotBar.is_hided():
				$HotBarLayer/HotBar.show()
			if event.scancode == KEY_1:
				$HotBarLayer/HotBar.set_slot(1,State_Choiced_Slot)
				State_Choiced_Slot=1
			elif event.scancode == KEY_2:
				$HotBarLayer/HotBar.set_slot(2,State_Choiced_Slot)
				State_Choiced_Slot=2
			elif event.scancode == KEY_3:
				$HotBarLayer/HotBar.set_slot(3,State_Choiced_Slot)
				State_Choiced_Slot=3
			$HideTimer.start()

func play_in_state(animation):
	State_in_Animation = true
	$BodySprite.play(animation)
	#$WeaponSprite.play(animation)
	yield($BodySprite, "animation_finished")
	State_in_Animation = false
	

func is_in_state():
	return State_in_Animation

func play(animation):
	$BodySprite.play(animation)
	#$WeaponSprite.play(animation)

func zoom_in():
	$Camera2D.zoom.x -= 0.1
	$Camera2D.zoom.y -= 0.1
	
func zoom_out():
	$Camera2D.zoom.x += 0.1
	$Camera2D.zoom.y += 0.1

func is_dead():
	return State_Cadaver

func reduse_hp(damage):
	if not State_Cadaver:
		State_HealthPoint_now -= damage
		if State_HealthPoint_now <= 0:
			play_in_state("death")
			State_Cadaver = true

func _set_state_attacking():
	State_Attacking = 1

func _on_player_inventory_changed():
# warning-ignore:return_value_discarded
	ResourceSaver.save("res://SCENES/PLAYER/inventory.tres", inventory)
	Glb.INVENTORY.update_inventory(inventory)
# warning-ignore:return_value_discarded
