if hp > 0
{
    hp--;
    flash_timer = 120;
    speed = 2;
    image_blend = c_red;
    audio_play_sound(snd_hurt, 1, false);
}