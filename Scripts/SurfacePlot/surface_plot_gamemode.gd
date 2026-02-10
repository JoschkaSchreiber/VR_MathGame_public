extends Node
## Base class to define any gamemode to be used in SurfacePlot stage.
##
## The derived classes can be used in the master class, to define gamemodes.
## Any gamemode needs to implement the methods:
## start_game()
## on_pointer_clicked()
## on_pointer_hovering()
## on_task_button_pressed()
## If the gamemode does not require one of the methods functionality, it should just contain a pass statement.
class_name SurfacePlotGamemode
