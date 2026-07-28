/// gill_sndp(nome, pitch)
// Toca um efeito sonoro do Gill com pitch, apenas se o som existir.
if (ds_map_exists(global.sndmap, argument0)) {
    return play_sound_pitch(argument0, argument1)
}
return 0
