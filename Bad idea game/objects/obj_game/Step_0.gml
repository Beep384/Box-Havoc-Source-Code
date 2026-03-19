if global.kill_count >= 10
{
    instance_activate_object(obj_door);
    if instance_exists(obj_basic_enemy)
    {
        instance_destroy(obj_basic_enemy);
    }
    if instance_exists(obj_speed_enemy)
    {
        instance_destroy(obj_speed_enemy);
    }
    if instance_exists(obj_tank_enemy)
    {
        instance_destroy(obj_tank_enemy);
    }
}