#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// TP INIT - efeito de "desaparecer" do Gill ao iniciar o teleporte.
// Solta energia vermelha (fogo) de um lado e azul (gelo) do outro.
image_speed=0
sprite_index=spr1x1
visible=0
depth=-6
life=26
maxlife=26
emit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
life-=1
emit+=1
if (life>6) {
    // lado fogo (vermelho/laranja)
    repeat(3) {
        p=instance_create(x+random_range(-34,2),y+random_range(-170,-10),GillParticle)
        p.image_blend=choose(c_red,c_orange,c_yellow)
        p.vspeed=random_range(-3,-7)
        p.hspeed=random_range(-4,1)
        p.gravity=0.12
        p.image_xscale=random_range(0.6,1.4)
    }
    // lado gelo (azul/ciano)
    repeat(3) {
        p=instance_create(x+random_range(-2,34),y+random_range(-170,-10),GillParticle)
        p.image_blend=choose(c_blue,c_aqua,c_white)
        p.vspeed=random_range(-3,-7)
        p.hspeed=random_range(-1,4)
        p.gravity=0.12
        p.image_xscale=random_range(0.6,1.4)
    }
}
if (life<=0) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// flash de energia crescente no ponto de saida
var t;
t=1-(life/maxlife)
draw_set_blend_mode(bm_add)
draw_set_alpha(min(1,t)*0.8)
draw_set_color(merge_color(c_white,c_fuchsia,t))
draw_ellipse(x-40*t-20,y-180,x+40*t+20,y+20,0)
draw_set_alpha(min(1,t)*0.5)
draw_set_color(c_white)
draw_ellipse(x-20*t-10,y-100,x+20*t+10,y+10,0)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
