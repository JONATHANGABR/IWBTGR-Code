#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// SERAPHIC WAVE - parede de energia divina do Seraphic Wing.
// E uma barra retangular (largura/altura definidas via image_xscale/yscale).
// Perigosa no contato. O spawner cria pares (acima/abaixo) deixando uma fresta segura.
image_speed=0
// === SPRITE DA ONDA DO SERAPHIC WING (substitua pelo seu) ===
// IMPORTANTE: o codigo escala esse sprite em tempo real assumindo ~8x8 com
// origem no centro (4,4). Se o seu tiver outro tamanho, ajuste os
// image_xscale/image_yscale em Gill.gml (estado seraphic_fire).
sprite_index=spr1x1   // placeholder - troque pelo seu sprite da onda
image_blend=c_white
nonstick=1
depth=-2
life=80
emit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
life-=1
emit+=1
if (emit mod 2 == 0) {
    repeat(3) {
        p=instance_create(x+random_range(-40,40),y+random_range(-image_yscale*4,image_yscale*4),GillParticle)
        p.image_blend=choose(c_white,c_yellow,c_aqua,c_red)
        p.speed=random_range(0,1)
        p.gravity=0
        p.fade=0.1
    }
}
if (life<=0) instance_destroy()
if (x< -120 || x>920) instance_destroy()
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
draw_set_blend_mode(bm_add)
draw_set_alpha(min(1,life/30)*0.5)
draw_self()
draw_set_alpha(min(1,life/30)*0.8)
draw_set_color(c_white)
// contorno brilhante
var w,h;
w=4*image_xscale
h=4*image_yscale
draw_rectangle(x-w,y-h,x+w,y+h,1)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
