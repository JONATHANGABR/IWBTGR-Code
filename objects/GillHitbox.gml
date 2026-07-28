#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// HITBOX do Gill - regiao do corpo que recebe tiros do jogador.
// Invisivel (so mascara). Segue o Gill e repassa o dano.
image_speed=0
// === MASCARA DE COLISAO DO CORPO (substitua pela sua) ===
// Sprite invisivel do tamanho do corpo do Gill. Ex.: sprite_index=sprSeuGillMask
sprite_index=spr1x1   // placeholder generico - troque pela sua mascara
visible=0
solid=0
depth=0
hitSpark=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (!instance_exists(Gill)) { instance_destroy(); exit }
var g;
g=Gill
x=g.x
y=g.y
image_xscale=g.image_xscale
image_yscale=g.image_yscale
#define Collision_bullet
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var g;
g=Gill
if (!instance_exists(g)) exit
if (g.invuln) {
    // durante intro/teleporte/seraphic/ressurreicao: bloqueia tiro mas nao causa dano
    with (other) instance_destroy()
    exit
}
// aplica dano
g.hp-=other.damage
g.dmgWindow+=other.damage
g.hitFlash=8
with (other) instance_destroy()
gill_snd("hit")
// faiscas de impacto na cor do elemento vigente
var col;
col=c_white
if (g.element=="fire") col=choose(c_red,c_orange)
if (g.element=="ice") col=choose(c_blue,c_aqua)
repeat(4) {
    p=instance_create(x+random_range(-20,20),y-random_range(20,150),GillParticle)
    p.image_blend=col
    p.direction=random_range(-120,-60)
    p.speed=random_range(2,5)
    p.gravity=0.2
}
// STAGGER: dano explosivo interrompe o Gill e o deixa vulneravel
if ((g.state=="combat") && g.dmgWindow>=g.stunThreshold) {
    g.dmgWindow=0
    g.state="stun"
    g.stunTime=0
    g.action="none"
    g.atime=0
    g.cd=0
    g.invuln=0
    g.dialogueText="Impossivel...!"
    g.dialogueTimer=120
    gill_snd("hit")
    if (instance_exists(GillHUD)) GillHUD.phaseFlash=30
}
