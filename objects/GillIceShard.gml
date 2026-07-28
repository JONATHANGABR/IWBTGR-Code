#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// ICE SHARD / CRYOKINESIS - fragmento de gelo do Gill.
// Pode ser lancado reto ou cair do ceu (rain).
image_speed=0.2
// === SPRITE DO FRAGMENTO DE GELO (substitua pelo seu) ===
sprite_index=spr1x1   // placeholder - troque pelo seu sprite de gelo
image_angle=random(360)
nonstick=1
depth=-2
emit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
image_angle+=4
emit+=1
// rastro congelante
if (emit mod 3 == 0) {
    p=instance_create(x,y,GillParticle)
    p.image_blend=choose(c_blue,c_aqua,c_white)
    p.image_xscale=random_range(0.5,1.0)
    p.image_yscale=p.image_xscale
    p.speed=0
    p.gravity=0
    p.fade=0.1
}
if (x< -50 || x>850 || y< -50 || y>650) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
draw_set_blend_mode(bm_add)
draw_self()
draw_set_alpha(0.5)
draw_set_color(c_aqua)
draw_ellipse(x-8,y-8,x+8,y+8,0)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
