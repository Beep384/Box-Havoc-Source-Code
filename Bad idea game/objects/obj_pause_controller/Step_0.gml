if position_meeting(mouse_x, mouse_y, id) && mouse_check_button_pressed(mb_left)
{
    instance_deactivate_layer("Pause_Layer");
    instance_activate_layer("Instances");
    instance_deactivate_object(obj_door);
}