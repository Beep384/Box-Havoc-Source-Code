if instance_exists(obj_player)
{
    move_towards_point(obj_player.x, obj_player.y, speed);
}

if hp == 0
{
    global.kill_count++;
    part_particles_create(ps, x, y, pt, 20);
    instance_destroy();
}

if flash_timer == 0
{
    image_blend = c_white;
    speed = 8;
}

if flash_timer > 0
{
    flash_timer--;
}