#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// HUD do boss GILL. Desenha barra de vida, nome, fase, falas e efeitos de tela.
image_speed=0
sprite_index=spr1x1
visible=0
depth=-100
t=0
phaseFlash=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
t+=1
if (phaseFlash>0) phaseFlash-=1
if (!instance_exists(Gill)) { instance_destroy(); exit }
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var g;
g=Gill
// ===== FAIXAS CINEMATOGRAFICAS (letterbox) =====
var cine;
cine=0
if (g.state=="intro" || g.state=="seraphic_prep" || g.state=="seraphic_fire" || g.state=="dead" || g.state=="resurrect" || g.state=="final_intro" || g.state=="defeated") cine=1
if (cine) {
    draw_set_color(c_black)
    draw_set_alpha(1)
    draw_rectangle(0,0,800,26,0)
    draw_rectangle(0,582,800,608,0)
}

// ===== BARRA DE VIDA NO TOPO =====
var bx,by,bw,bh;
bw=620
bh=24
bx=(800-bw)/2
by=30
// moldura dourada
draw_set_color(c_black)
draw_set_alpha(0.75)
draw_rectangle(bx-6,by-6,bx+bw+6,by+bh+6,0)
draw_set_alpha(1)
draw_set_color(make_color_rgb(180,150,40))
draw_rectangle(bx-4,by-4,bx+bw+4,by+bh+4,0)
draw_set_color(make_color_rgb(40,12,12))
draw_rectangle(bx-2,by-2,bx+bw+2,by+bh+2,0)
draw_set_color(make_color_rgb(20,6,6))
draw_rectangle(bx,by,bx+bw,by+bh,0)

// fraccao de vida (smooth) e chip de dano
var frac,chp;
frac=min(1,max(0,g.hpdisplay/g.maxhp))
chp =min(1,max(0,g.hp/g.maxhp))

// chip de dano recente (branco/amarelo atras da barra)
draw_set_color(make_color_rgb(220,200,90))
draw_rectangle(bx,by,bx+bw*chp,by+bh,0)

// preenchimento principal: dualidade fogo(vermelho)/gelo(azul) pulsante
var fillc;
if (frac<0.25) {
    fillc=merge_color(c_red,c_white,0.5+0.5*sin(t*0.4))
} else {
    fillc=merge_color(c_red,c_blue,0.5+0.5*sin(t*0.05))
}
draw_set_color(fillc)
draw_rectangle(bx+1,by+1,bx+bw*frac-1,by+bh-1,0)
// brilho interno superior
draw_set_alpha(0.35)
draw_set_color(c_white)
draw_rectangle(bx+2,by+2,bx+bw*frac-2,by+8,0)
draw_set_alpha(1)
// linha central divisoria fogo/gelo
draw_set_alpha(0.6)
draw_set_color(make_color_rgb(255,240,200))
draw_line(bx+bw*0.5,by,bx+bw*0.5,by+bh)
draw_set_alpha(1)

// ===== NOME "GILL" =====
var pulse;
pulse=0.5+0.5*sin(t*0.06)
draw_set_font(fDrac)
draw_set_halign(1)
draw_set_valign(2)
var ny;
ny=by-2
// sombra
draw_set_color(c_black)
draw_text_transformed(400,ny+2,"GILL",1.7,1.7,0)
// texto com brilho vermelho/azul
draw_set_color(merge_color(c_red,c_blue,0.5+0.5*sin(t*0.08)))
draw_text_transformed(400,ny,"GILL",1.7,1.7,0)
draw_set_color(make_color_rgb(255,240,220))
draw_text_transformed(400,ny-1,"GILL",1.5,1.5,0)

// ===== INDICADOR DE FASE =====
var plabel;
plabel=""
switch (g.phase) {
    case 1: plabel="I  -  O INICIO"; break
    case 2: plabel="II  -  PODER ELEMENTAL"; break
    case 3: plabel="III  -  TELEPORTE"; break
    case 4: plabel="IV  -  METEOR STRIKE"; break
    case 5: plabel="V  -  SERAPHIC WING"; break
    case 6: plabel="VI  -  QUEDA"; break
    case 7: plabel="FINAL  -  IRA DIVINA"; break
}
draw_set_font(fNes)
draw_set_halign(1)
draw_set_valign(2)
var pf;
pf=0
if (phaseFlash>0) pf=phaseFlash/30
draw_set_color(c_black)
draw_text_transformed(400,by+bh+16+1,plabel,1,1,0)
draw_set_color(merge_color(make_color_rgb(255,220,120),c_white,pf))
draw_text_transformed(400,by+bh+16,plabel,1,1,0)

// ===== ESTADO DE RESSURREICAO =====
if (g.state=="resurrect") {
    draw_set_font(fDrac)
    draw_set_halign(1)
    draw_set_valign(1)
    draw_set_color(c_black)
    draw_text_transformed(400,300+2,"RESSURGINDO",1.4,1.4,0)
    draw_set_color(merge_color(c_red,c_blue,0.5+0.5*sin(t*0.2)))
    draw_text_transformed(400,300,"RESSURGINDO",1.4,1.4,0)
}

// ===== CAIXA DE FALAS =====
if (g.dialogueTimer>0 && g.dialogueText!="") {
    var dx,dy,dw,dh;
    dw=560
    dh=46
    dx=(800-dw)/2
    dy=520
    draw_set_color(c_black)
    draw_set_alpha(0.8)
    draw_rectangle(dx-6,dy-6,dx+dw+6,dy+dh+6,0)
    draw_set_alpha(1)
    draw_set_color(merge_color(c_red,c_blue,0.5+0.5*sin(t*0.1)))
    draw_rectangle(dx-6,dy-6,dx+dw+6,dy+dh+6,1)
    draw_set_color(make_color_rgb(30,30,40))
    draw_rectangle(dx,dy,dx+dw,dy+dh,0)
    // texto
    draw_set_font(fNes)
    draw_set_halign(1)
    draw_set_valign(1)
    draw_set_color(c_black)
    draw_text_transformed(400,dy+dh/2+2,g.dialogueText,1.4,1.4,0)
    draw_set_color(make_color_rgb(255,245,220))
    draw_text_transformed(400,dy+dh/2,g.dialogueText,1.4,1.4,0)
}

// ===== FLASH DE TELA =====
if (g.flashAlpha>0) {
    var fc;
    fc=c_white
    if (g.flash==2) fc=c_red
    if (g.flash==3) fc=c_blue
    if (g.flash==4) fc=make_color_rgb(255,230,120)
    draw_set_color(fc)
    draw_set_alpha(g.flashAlpha)
    draw_rectangle(0,0,800,608,0)
    draw_set_alpha(1)
}
