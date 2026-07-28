#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// =====================================================================
//  GILL  -  BOSS FINAL (Street Fighter III: 3rd Strike)
//  Corpo metade fogo (vermelho) / metade gelo (azul). Muito dificil de matar.
//  Fases: 1 inicio -> 2 elemental -> 3 teleporte -> 4 meteor ->
//         5 seraphic -> 6 queda/ressurreicao -> FINAL (ira divina)
// =====================================================================
image_speed=0
// === SPRITE DO CORPO DO GILL (substitua pelo seu) ===
// Esperado ~64x96, origem na base-centro (ex.: 32,96). Ex.: sprite_index=sprSeuGill
sprite_index=spr1x1   // placeholder generico - troque pelo seu sprite
nonstick=true

// --- escala do corpo (ajuste ao colocar o sprite real do Gill) ---
gScale=1.8

// --- vida ---
maxhp=180          // << AJUSTE A DIFICULDADE AQUI (alto = mais dificil)
hp=maxhp
hpdisplay=maxhp

// --- estado geral ---
state="intro"      // intro, combat, teleport, stun, seraphic_prep, seraphic_fire, dead, resurrect, final_intro, defeated
timer=0
phase=1
resurrected=0      // so pode ressuscitar UMA vez
invuln=1           // comeca invulneravel durante a intro

// --- combate / acoes ---
action="none"      // none, fireball, ice, combo, meteor
atime=0
cd=80              // cooldown ate a proxima acao
element="fire"
facing=-1

// --- teleporte ---
tptime=0
tpDestX=400
tpDestY=543

// --- seraphic ---
stime=0
seraphicCD=0

// --- meteor ---
meteorCD=0

// --- stagger / interrupcao ---
dmgWindow=0
stunThreshold=16   // dano rapido acima disso derruba o Gill (janela p/ jogador)
stunTime=0

// --- morte / ressurreicao ---
dtime=0
rtime=0
fitime=0
etime=0

// --- falas ---
dialogueText=""
dialogueTimer=0

// --- efeitos de tela ---
flash=0            // 0=none 1=white 2=red 3=blue 4=gold
flashAlpha=0
shake=0
hitFlash=0
image_alpha=1

// posiciona no chao (origem do sprite = base-centro)
y=543
image_xscale=gScale*facing
image_yscale=gScale

// cria dependentes
instance_create(x,y,GillHitbox)
instance_create(0,0,GillHUD)

// fala de abertura
dialogueText="Eu sou Gill. Curve-se ao seu deus."
dialogueTimer=210
timer=0

#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
timer+=1

// ===== atualizacoes globais =====
// barra de vida suave
hpdisplay+=(hp-hpdisplay)*0.12
if (hpdisplay<0) hpdisplay=0
// decai efeitos
if (flashAlpha>0) { flashAlpha*=0.9; if (flashAlpha<0.02) flashAlpha=0 }
if (hitFlash>0) hitFlash-=1
if (dmgWindow>0) dmgWindow*=0.96
if (seraphicCD>0) seraphicCD-=1
if (meteorCD>0) meteorCD-=1
if (dialogueTimer>0) dialogueTimer-=1

// screen shake (precisa da view 0 ligada na sala)
if (shake>0) {
    view_xview[0]=irandom_range(-shake,shake)
    view_yview[0]=irandom_range(-shake,shake)
    shake*=0.86
    if (shake<0.4) { shake=0; view_xview[0]=0; view_yview[0]=0 }
} else {
    view_xview[0]=0
    view_yview[0]=0
}

// ===== gatilho de morte (vida chegou a zero) =====
if (hp<=0 && state!="dead" && state!="resurrect" && state!="defeated") {
    hp=0
    state="dead"
    dtime=0
    invuln=1
    action="none"
    atime=0
    phase=6
    if (instance_exists(GillHUD)) GillHUD.phaseFlash=40
    if (!resurrected) {
        dialogueText="Isto... nao pode ser... o fim..."
    } else {
        dialogueText="Nao... a profecia... eu era o eleito..."
    }
    dialogueTimer=180
    flash=2
    flashAlpha=0.6
    shake=16
    gill_snd("snd_boom")
}

// ===== maquina de estados =====
switch (state) {

case "intro": {
    // Gill aparece e se impoe; invulneravel.
    if (timer==40) {
        // efeito de entrada tipo TP End
        instance_create(x,y,GillTPEnd)
        gill_snd("snd_boom")
        flash=4
        flashAlpha=0.4
    }
    if (timer>=150) {
        state="combat"
        invuln=0
        cd=40
        dialogueTimer=0
    }
    break
}

case "combat": {
    // --- transicao de fase por % de vida ---
    var dp;
    if (resurrected) dp=7
    else if (hp>maxhp*0.70) dp=1
    else if (hp>maxhp*0.45) dp=2
    else if (hp>maxhp*0.25) dp=3
    else if (hp>maxhp*0.18) dp=4
    else dp=5
    if (dp>phase) {
        phase=dp
        if (instance_exists(GillHUD)) GillHUD.phaseFlash=44
        flash=4
        flashAlpha=0.4
        cd=44
        if (phase==2) dialogueText="Os elementos curvam-se a minha vontade."
        if (phase==3) dialogueText="Nao adianta fugir. Eu estou em toda parte."
        if (phase==4) dialogueText="Que os ceus caiam sobre ti!"
        if (phase==5) dialogueText="Agora... contemple o poder divino."
        if (phase>=2) dialogueTimer=170
        gill_snd("hit")
    }

    if (action!="none") atime+=1
    if (cd>0) cd-=1

    // --- escolha da proxima acao ---
    if (action=="none" && cd<=0 && instance_exists(player)) {
        var pick;
        pick=irandom(99)
        // SERAPHIC WING (disponivel na fase 5+ e vida baixa)
        if (phase>=5 && seraphicCD<=0 && hp<maxhp*0.22 && pick<55) {
            state="seraphic_prep"
            stime=0
            invuln=1
            seraphicCD=900
            dialogueText="Testemunha o poder divino... SERAPHIC WING!"
            dialogueTimer=160
            flash=4
            flashAlpha=0.35
            action="none"
            atime=0
        }
        // TELEPORTE (fase 3+)
        else if (phase>=3 && pick<gillTPChance()) {
            state="teleport"
            tptime=0
            invuln=1
            action="none"
            atime=0
            instance_create(x,y,GillTPInit)
            // destino: perto / atras / a frente do jogador
            var mode;
            mode=irandom(2)
            if (mode==0) tpDestX=global.px+choose(110,-110)       // atras/lado
            else if (mode==1) tpDestX=global.px-facing*sign(global.px-x)*120 // aproxima
            else tpDestX=global.px                                  // em cima
            tpDestX=median(70,tpDestX,730)
            tpDestY=543
            gill_snd("hit")
        }
        // METEOR STRIKE (fase 4+)
        else if (phase>=4 && meteorCD<=0 && pick<45) {
            action="meteor"
            atime=0
            meteorCD=210
            element="fire"
        }
        // ataque normal
        else gillPickAttack()
    }

    // --- execucao da acao atual ---
    if (action!="none") gillRunAction()
    break
}

case "teleport": {
    tptime+=1
    // some (dissolve)
    image_alpha=max(0,1-tptime/16)
    if (tptime==16) {
        x=tpDestX
        y=tpDestY
        instance_create(x,y,GillTPEnd)
        flash=1
        flashAlpha=0.25
    }
    if (tptime>=26) image_alpha=min(1,(tptime-26)/8)
    // vira pra o jogador e ataca de surpresa
    if (tptime==30) {
        facing=sign(global.px-x)
        if (facing==0) facing=1
        // ataque surpresa rapido
        var handx,handy,n;
        handx=x+facing*36
        handy=y-110
        element=choose("fire","ice")
        n=2
        if (phase>=7) n=3
        var fb;
        for (i=0;i<n;i+=1) {
            if (element=="fire") fb=instance_create(handx,handy,GillFireball)
            else fb=instance_create(handx,handy,GillIceShard)
            fb.direction=point_direction(handx,handy,global.px,global.py)+(i-(n-1)/2)*14
            fb.speed=8
        }
        gill_snd("hit")
    }
    if (tptime>=66) {
        state="combat"
        invuln=0
        image_alpha=1
        cd=cdBase()*0.5
    }
    break
}

case "stun": {
    // vulneravel: o jogador tem uma janela de dano livre
    stunTime+=1
    image_alpha=0.85+0.15*sin(timer*0.5)
    if (stunTime>130) {
        state="combat"
        stunTime=0
        dmgWindow=0
        image_alpha=1
        cd=30
    }
    break
}

case "seraphic_prep": {
    stime+=1
    shake=max(shake,3)
    // energia converge para o Gill
    if (stime mod 3 == 0) {
        a=random(360)
        d=random_range(120,220)
        p=instance_create(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),GillParticle)
        p.image_blend=choose(c_white,c_yellow,c_red,c_blue)
        p.direction=point_direction(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),x,y-80)
        p.speed=random_range(8,14)
        p.gravity=0
        p.fade=0.06
    }
    if (stime>=60) flashAlpha=max(flashAlpha,min(0.8,(stime-60)/60))
    if (stime>=120) {
        state="seraphic_fire"
        stime=0
        flash=4
        flashAlpha=0.95
        shake=20
        gill_snd("snd_boom")
        dialogueText=""
        dialogueTimer=0
    }
    break
}

case "seraphic_fire": {
    stime+=1
    // ondas de energia divina varrendo a arena, com frestas seguras
    if (stime>4 && stime<=150 && (stime mod 24)==5) {
        var dir,gapY,gapH;
        dir=choose(-1,1)
        // fresta segura no chao OU na altura do pulo (obriga o jogador a reagir)
        if (choose(0,1)==0) { gapY=543-24; gapH=64 }     // ficar no chao
        else { gapY=543-104; gapH=64 }                   // pular
        var startX;
        startX=(dir<0) ? 860 : -60
        // barra de cima
        var topH;
        topH=gapY-gapH/2
        if (topH>4) {
            var b;
            b=instance_create(startX,topH/2,GillSeraphicWave)
            b.image_xscale=9
            b.image_yscale=topH/8
            b.hspeed=dir*8
            b.image_blend=c_white
        }
        // barra de baixo
        var botY0,botH;
        botY0=gapY+gapH/2
        botH=608-botY0
        if (botH>4) {
            var b;
            b=instance_create(startX,botY0+botH/2,GillSeraphicWave)
            b.image_xscale=9
            b.image_yscale=botH/8
            b.hspeed=dir*8
            b.image_blend=c_white
        }
        gill_snd("hit")
    }
    if (stime>=150) {
        state="combat"
        invuln=0
        cd=cdBase()
    }
    break
}

case "dead": {
    dtime+=1
    // cai/tomba
    image_angle=min(80,image_angle+2)
    image_alpha=max(0.4,1-dtime/200)
    if (dtime mod 8 == 0) {
        p=instance_create(x+random_range(-30,30),y-random_range(20,150),GillParticle)
        p.image_blend=choose(c_red,c_blue,c_white)
        p.direction=random_range(-100,-80)
        p.speed=random_range(1,3)
        p.gravity=0.1
    }
    if (!resurrected && dtime>=140) {
        state="resurrect"
        rtime=0
        resurrected=1
        phase=7
        if (instance_exists(GillHUD)) GillHUD.phaseFlash=44
        dialogueText="EU SOU IMORTAL!"
        dialogueTimer=180
        flash=4
        flashAlpha=0.7
        shake=18
    } else if (resurrected && dtime>=120) {
        state="defeated"
        etime=0
        dialogueText="Como ousas... a profecia..."
        dialogueTimer=200
    }
    break
}

case "resurrect": {
    rtime+=1
    invuln=1
    image_angle=max(0,image_angle-3)
    image_alpha=min(1,0.4+rtime/200*0.6)
    // recupera vida gradualmente
    hp=min(maxhp,hp+maxhp/200)
    // vortice de energia vermelha + azul
    if (rtime mod 2 == 0) {
        var a,d;
        a=random(360)
        d=160
        p=instance_create(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),GillParticle)
        p.image_blend=choose(c_red,c_orange)
        p.direction=point_direction(x+lengthdir_x(d,a),y-80+lengthdir_y(d,a),x,y-80)
        p.speed=10
        p.gravity=0
        p.fade=0.05
        p=instance_create(x+lengthdir_x(-d,a+45),y-80+lengthdir_y(-d,a+45),GillParticle)
        p.image_blend=choose(c_blue,c_aqua)
        p.direction=point_direction(x+lengthdir_x(-d,a+45),y-80+lengthdir_y(-d,a+45),x,y-80)
        p.speed=10
        p.gravity=0
        p.fade=0.05
    }
    if (rtime mod 30 == 0) { flash=4; flashAlpha=0.3 }
    if (rtime>=200) {
        hp=maxhp
        state="final_intro"
        fitime=0
        flash=4
        flashAlpha=0.8
        shake=20
        gill_snd("snd_boom")
        image_angle=0
        image_alpha=1
    }
    break
}

case "final_intro": {
    fitime+=1
    if (fitime==1) {
        phase=7
        if (instance_exists(GillHUD)) GillHUD.phaseFlash=50
        dialogueText="Agora veras o meu verdadeiro poder."
        dialogueTimer=150
    }
    if (fitime>=90) {
        state="combat"
        invuln=0
        cd=20
        seraphicCD=300    // pode usar seraphic de novo na fase final
    }
    break
}

case "defeated": {
    etime+=1
    // sequencia de explosao final
    if (etime mod 6 == 0) {
        repeat(10) {
            p=instance_create(x+random_range(-50,50),y-random_range(0,160),GillParticle)
            p.image_blend=choose(c_white,c_yellow,c_red,c_blue,c_orange)
            p.direction=random(360)
            p.speed=random_range(2,9)
            p.gravity=0.2
        }
        flash=choose(1,4)
        flashAlpha=0.4
        shake=12
        gill_snd("snd_boom")
    }
    image_alpha=max(0,1-etime/120)
    if (etime==80) {
        instance_create(x,y-60,GillOrb)
    }
    if (etime>=130) {
        instance_destroy()
    }
    break
}

} // fim do switch

// ===== frente sempre voltada ao jogador (fora de estados especiais) =====
if (state=="combat" || state=="stun" || state=="teleport") {
    var nf;
    nf=sign(global.px-x)
    if (nf!=0) facing=nf
}
image_xscale=gScale*facing
image_yscale=gScale

#define Collision_player
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// contato com o corpo do Gill: so mata quando ele esta "ativo" (nao atordoado/caido/morto)
if (state=="combat" || state=="teleport" || state=="seraphic_prep" || state=="seraphic_fire") {
    killPlayer(id)
}

#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
// aura elemental
var aurac;
aurac=c_white
if (element=="fire") aurac=merge_color(c_red,c_orange,0.5)
if (element=="ice") aurac=merge_color(c_blue,c_aqua,0.5)
draw_set_blend_mode(bm_add)
draw_set_alpha(0.18*image_alpha)
draw_set_color(aurac)
draw_ellipse(x-70,y-190,x+70,y+10,0)
draw_set_alpha(1)

// aura dourada gigante durante o Seraphic Wing
if (state=="seraphic_prep" || state=="seraphic_fire") {
    var s;
    s=(state=="seraphic_prep") ? min(1,stime/120) : 1
    draw_set_alpha(0.4*s)
    draw_set_color(merge_color(c_yellow,c_white,0.5+0.5*sin(timer*0.3)))
    draw_ellipse(x-110*s,y-260*s,x+110*s,y+40*s,0)
    // "asas" de luz
    draw_set_alpha(0.3*s)
    draw_set_color(c_white)
    draw_ellipse(x-160*s,y-150,x+160*s,y-90,0)
}
draw_set_blend_mode(bm_normal)

// corpo do Gill
draw_self()

// flash branco ao levar dano
if (hitFlash>0) {
    draw_set_blend_mode(bm_add)
    draw_set_alpha(0.6)
    draw_set_color(c_white)
    draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,c_white,0.8)
    draw_set_alpha(1)
    draw_set_blend_mode(bm_normal)
}
