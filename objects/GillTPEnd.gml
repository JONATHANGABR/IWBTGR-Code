#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// TP END - efeito de "reaparecer" do Gill ao terminar o teleporte.
// Particulas convergem para o centro + flash.
image_speed=0
sprite_index=spr1x1
visible=0
depth=-6
life=24
maxlife=24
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
    repeat(4) {
        // faiscas que voam de fora para dentro
        a=random(360)
        d=random_range(60,120)
        p=instance_create(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),GillParticle)
        p.image_blend=choose(c_white,c_aqua,c_red,c_yellow)
        // velocidade em direcao ao centro
        p.direction=point_direction(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),x,y-80)
        p.speed=random_range(6,11)
        p.gravity=0
        p.fade=0.08
    }
}
if (life<=0) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var t;
t=1-(life/maxlife)
draw_set_blend_mode(bm_add)
// pulso de luz branco/dourado
draw_set_alpha(min(1,t*1.4)*0.7)
draw_set_color(c_white)
draw_ellipse(x-50,y-190,x+50,y+10,0)
draw_set_alpha(min(1,t)*0.5)
draw_set_color(merge_color(c_aqua,c_white,t))
draw_ellipse(x-90,y-230,x+90,y+50,0)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
