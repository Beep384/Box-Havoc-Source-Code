// Player goes very fast without this for some reason
xsp = 0;
ysp = 0; 

if keyboard_check(ord("A"))
{
    xsp -= movement_speed;
}

if keyboard_check(ord("D"))
{
    xsp += movement_speed;
}

if keyboard_check(ord("W"))
{
    ysp -= movement_speed;
}

if keyboard_check(ord("S"))
{
    ysp += movement_speed;
}

move_and_collide(xsp, ysp, obj_walls);

if mouse_check_button(mb_left) && attack_cooldown == 0
{
    instance_create_depth(x, y, -10, obj_bullet);
    audio_play_sound(snd_shoot, 1, false);
    attack_cooldown = 10;
}

if attack_cooldown > 0
{
    attack_cooldown--;
}

image_angle = point_direction(x, y, mouse_x, mouse_y);

if keyboard_check_pressed(vk_escape)
{
    instance_deactivate_layer("Instances");
    instance_activate_layer("Pause_Layer");
}

if damage_cooldown > 0
{
    damage_cooldown--;
}

if flash_timer > 0
{
    flash_timer--;
}

if flash_timer == 0
{
    image_blend = c_white;
}

if hp == 0
{
    instance_deactivate_layer("Instances");
    if instance_exists(obj_bullet)
    {
        instance_destroy(obj_bullet);
    }
    instance_activate_layer("Death_Layer");
    audio_stop_all();
}

if hp < 0
{
    hp = 0;
}

if keyboard_check(vk_shift)
{
    movement_speed = sprint_speed;
} else if keyboard_check_released(vk_shift)
{
    movement_speed = default_speed;
}