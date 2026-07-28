#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// METEOR - meteoro de energia que cai do ceu (METEOR STRIKE).
// Perigoso no contato. Ao atingir o chao, explode (area + shake + flash).
image_speed=0
// === SPRITE DO METEORO (substitua pelo seu) ===
sprite_index=spr1x1   // placeholder - troque pelo seu sprite de meteoro
image_angle=random(360)
nonstick=1
depth=-3
vspeed=15
gravity=0.5
emit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
image_angle+=11
emit+=1
// rastro de chamas
if (emit mod 2 == 0) {
    repeat(2) {
        p=instance_create(x+random_range(-8,8),y+random_range(-8,8),GillParticle)
        p.image_blend=choose(c_orange,c_red,c_yellow)
        p.image_xscale=random_range(0.7,1.3)
        p.image_yscale=p.image_xscale
        p.speed=0
        p.gravity=0
        p.fade=0.12
    }
}
// impacto no chao
if (y>=543) {
    // explosao de particulas
    repeat(26) {
        pp=instance_create(x,533,GillParticle)
        pp.image_blend=choose(c_orange,c_red,c_yellow,c_white)
        pp.direction=random(360)
        pp.speed=random_range(3,10)
        pp.gravity=0.25
        pp.image_xscale=random_range(0.8,1.8)
    }
    gill_snd("snd_boom")
    if (instance_exists(Gill)) {
        Gill.shake=16
        Gill.flash=1
        Gill.flashAlpha=0.5
    }
    instance_destroy()
}
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
draw_set_blend_mode(bm_add)
draw_self()
draw_set_alpha(0.6)
draw_set_color(c_yellow)
draw_ellipse(x-14,y-14,x+14,y+14,0)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
