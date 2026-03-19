if obj_player.hp > 0 && obj_player.damage_cooldown == 0
{
    obj_player.hp -= damage;
    obj_player.flash_timer = 120;
    obj_player.damage_cooldown = 120;
    obj_player.image_blend = c_red;
    audio_play_sound(snd_hurt, 1, false);
}
instance_destroy();