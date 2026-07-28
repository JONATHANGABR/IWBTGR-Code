#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// ORB da vitoria sobre o Gill. Recompensa final da boss fight.
image_speed=0
sprite_index=sprUnit
depth=0
bob=0
spin=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
bob+=0.08
spin+=4
y+=sin(bob)*0.4
if (random(3)<1) {
    p=instance_create(x,y,GillParticle)
    p.image_blend=choose(c_white,c_yellow,c_aqua,c_red)
    p.direction=random(360)
    p.speed=random_range(1,3)
    p.gravity=0
}
#define Collision_player
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (visible) {
    savedata("orb_gill",1)
    visible=0
    gill_snd("snd_boom")
    // salva o progresso
    if (global.diff!=3) {
        saveGame()
        world.autosave=200
    }
    alarm[0]=120
}
#define Alarm_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (!visible) exit
draw_set_blend_mode(bm_add)
draw_set_alpha(0.4)
draw_set_color(merge_color(c_red,c_blue,0.5+0.5*sin(spin*0.05)))
draw_ellipse(x-26,y-26,x+26,y+26,0)
draw_set_alpha(1)
draw_self()
draw_set_blend_mode(bm_normal)
