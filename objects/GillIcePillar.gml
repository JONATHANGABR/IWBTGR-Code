#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// ICE PILLAR - erupcao de gelo do chao (CRYOKINESIS).
// Fases: warn (telegrafo) -> rise (sobe) -> active (perigoso) -> fade.
image_speed=0
// === SPRITE DO PILAR DE GELO (substitua pelo seu) ===
// Esperado ~48x80, origem base-centro (ex.: 24,80). Cresce de baixo p/ cima.
sprite_index=spr1x1   // placeholder - troque pelo seu sprite de pilar de gelo
nonstick=1
depth=-2
state="warn"
time=0
warnTime=42
riseTime=14
activeTime=46
height=0
fullHeight=150
emit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
time+=1
emit+=1
image_yscale=height/80
if (state=="warn") {
    if (time>=warnTime) {
        state="rise"
        time=0
        gill_snd("snd_boom")
        if (instance_exists(Gill)) Gill.shake=6
    }
} else if (state=="rise") {
    height+=fullHeight/riseTime
    if (time>=riseTime) { state="active"; time=0; height=fullHeight }
} else if (state=="active") {
    // emite cristais
    if (emit mod 4 == 0) {
        p=instance_create(x+random_range(-16,16),y-height+random_range(0,20),GillParticle)
        p.image_blend=choose(c_blue,c_aqua,c_white)
        p.vspeed=random_range(-3,-6)
        p.gravity=0.15
    }
    if (time>=activeTime) { state="fade"; time=0 }
} else if (state=="fade") {
    height-=12
    if (height<=0) instance_destroy()
}
#define Collision_player
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (state=="rise" || state=="active") killPlayer(id)
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (state=="warn") {
    // telegrafo: linha + marcador pulsante no chao
    var pulse;
    pulse=0.5+0.5*sin(time*0.35)
    draw_set_alpha(0.25+0.3*pulse)
    draw_set_color(c_aqua)
    draw_line_width(x-2,0,x-2,543,2)
    draw_line_width(x+2,0,x+2,543,2)
    draw_set_alpha(0.7)
    draw_set_color(merge_color(c_blue,c_white,pulse))
    draw_rectangle(x-20,533,x+20,543,0)
    draw_set_alpha(1)
} else {
    draw_set_blend_mode(bm_add)
    draw_self()
    draw_set_blend_mode(bm_normal)
}
