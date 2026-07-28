/// gill_snd(nome)
// Toca um efeito sonoro do Gill apenas se o som existir no jogo.
// Evita crash caso o som ainda nao tenha sido adicionado a pasta data\.
if (ds_map_exists(global.sndmap, argument0)) {
    return play_sound(argument0)
}
return 0
