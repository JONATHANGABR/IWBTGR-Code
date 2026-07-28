#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// FIREBALL / PYROKINESIS - projetil de fogo do Gill.
// O spawner define direction + speed (ou hspeed/vspeed).
image_speed=0.4
// === SPRITE DA BOLA DE FOGO (substitua pelo seu) ===
sprite_index=spr1x1   // placeholder - troque pelo seu sprite de fireball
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
image_angle+=10
emit+=1
// rastro de chamas
if (emit mod 2 == 0) {
    repeat(2) {
        p=instance_create(x+random_range(-6,6),y+random_range(-6,6),GillParticle)
        p.image_blend=choose(c_red,c_orange,c_yellow)
        p.image_xscale=random_range(0.6,1.2)
        p.image_yscale=p.image_xscale
        p.speed=0
        p.gravity=0
        p.fade=0.12
    }
}
// destroi ao sair da arena
if (x< -50 || x>850 || y< -50 || y>650) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
draw_set_blend_mode(bm_add)
draw_self()
// nucleo brilhante
draw_set_alpha(0.6)
draw_set_color(c_yellow)
draw_ellipse(x-10,y-10,x+10,y+10,0)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
