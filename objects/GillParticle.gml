#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// Particula generica do Gill.
// O spawner define: image_blend (cor), hspeed, vspeed, gravity, e o resto.
image_speed=0
// === SPRITE DA PARTICULA (substitua pelo seu) ===
// Particula pequena; a cor vem do codigo (image_blend).
sprite_index=spr1x1   // placeholder - troque pelo seu sprite de particula
image_xscale=random_range(0.5,1.6)
image_yscale=image_xscale
image_angle=random(360)
spin=random_range(-10,10)
fade=random_range(0.02,0.07)
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
image_angle+=spin
image_xscale-=0.005
image_yscale=image_xscale
alpha-=fade
if (alpha<=0 || image_xscale<=0.15) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
draw_set_blend_mode(bm_add)
draw_self()
draw_set_blend_mode(bm_normal)
