#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// METEOR WARN - aviso visual de onde o meteoro vai cair.
// Ao terminar, gera o meteoro no topo.
image_speed=0
sprite_index=spr1x1
visible=0
depth=-1
time=0
dur=46
targetX=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
time+=1
if (time>=dur) {
    instance_create(targetX,-48,GillMeteor)
    instance_destroy()
}
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var pulse,t;
t=time/dur
pulse=0.5+0.5*sin(time*0.45)
// feixe de aviso descendo do ceu
draw_set_alpha(0.18+0.22*pulse)
draw_set_color(merge_color(c_red,c_yellow,pulse))
draw_line_width(targetX-3,0,targetX-3,543,2)
draw_line_width(targetX+3,0,targetX+3,543,2)
// marcador no chao (losango crescente)
draw_set_alpha(0.6+0.3*pulse)
draw_set_color(c_yellow)
draw_rectangle(targetX-22,534,targetX+22,543,0)
draw_set_color(c_red)
draw_rectangle(targetX-22,534,targetX+22,543,1)
draw_set_alpha(1)
