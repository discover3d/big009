extends Control

func _ready():
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel").find_child("Label").text="Название"
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel2").find_child("Label").text=Global.SelectedProduct.Name
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel3").find_child("Label").text="Производитель"
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel4").find_child("Label").text=Global.SelectedProduct.Producer
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel5").find_child("Label").text="Цена"
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel6").find_child("Label").text=str(Global.SelectedProduct.Price)
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel7").find_child("Label").text="Категория"
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel8").find_child("Label").text=Global.SelectedProduct.Category
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel9").find_child("Label").text="Серийный номер"
	get_node("ColorRect2/ScrollContainer/GridContainer/Panel10").find_child("Label").text=str(Global.SelectedProduct.id)
