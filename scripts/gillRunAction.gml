/// gillRunAction()
// Executa a acao atual do Gill com base no contador atime.
// Roda no contexto do Gill. action em {fireball, ice, combo, meteor}.
var handx,handy,i,p,fb,n,base,spd,variant,cnt,tx,w;
handx=x+facing*36
handy=y-110

if (action=="fireball") {
    // windup: chamas na mao
    if (atime>=10 && atime<16 && (atime mod 2 == 0)) {
        p=instance_create(handx,handy,GillParticle)
        p.image_blend=choose(c_red,c_orange,c_yellow)
        p.speed=0
        p.gravity=0
        p.fade=0.15
    }
    if (atime==16) {
        n=1
        if (phase>=2) n=2
        if (phase>=3) n=3
        if (phase>=7) n=4
        base=point_direction(handx,handy,global.px,global.py)
        spd=7
        if (phase>=2) spd=8
        if (phase>=7) spd=9
        for (i=0;i<n;i+=1) {
            fb=instance_create(handx,handy,GillFireball)
            fb.direction=base+(i-(n-1)/2)*13
            fb.speed=spd
        }
        gill_snd("hit")
    }
    if (atime>=46) { action="none"; atime=0; cd=cdBase()+irandom(10) }
}

else if (action=="ice") {
    if (atime>=10 && atime<16 && (atime mod 2 == 0)) {
        p=instance_create(handx,handy,GillParticle)
        p.image_blend=choose(c_blue,c_aqua,c_white)
        p.speed=0
        p.gravity=0
        p.fade=0.15
    }
    if (atime==16) {
        variant=irandom(2)
        if (phase>=7) variant=irandom(3)
        if (variant==0) {
            // reta: fragmentos no jogador
            n=2
            if (phase>=3) n=3
            base=point_direction(handx,handy,global.px,global.py)
            for (i=0;i<n;i+=1) {
                fb=instance_create(handx,handy,GillIceShard)
                fb.direction=base+(i-(n-1)/2)*12
                fb.speed=7
            }
        } else if (variant==1) {
            // chuva de gelo do ceu perto do jogador
            cnt=3
            if (phase>=3) cnt=5
            if (phase>=7) cnt=7
            for (i=0;i<cnt;i+=1) {
                fb=instance_create(median(40,global.px+irandom_range(-150,150),760),-20,GillIceShard)
                fb.vspeed=9
                fb.hspeed=0
            }
        } else {
            // pilar de gelo do chao (forca movimento)
            instance_create(median(40,global.px,760),543,GillIcePillar)
            if (phase>=3) instance_create(median(40,global.px+90,760),543,GillIcePillar)
            if (phase>=3) instance_create(median(40,global.px-90,760),543,GillIcePillar)
            if (phase>=7) instance_create(median(40,global.px+180,760),543,GillIcePillar)
        }
        gill_snd("hit")
    }
    if (atime>=46) { action="none"; atime=0; cd=cdBase()+irandom(10) }
}

else if (action=="combo") {
    // rajada de fogo e depois gelo (alternancia elemental)
    if (atime==14) {
        element="fire"
        n=2
        if (phase>=3) n=3
        base=point_direction(handx,handy,global.px,global.py)
        for (i=0;i<n;i+=1) {
            fb=instance_create(handx,handy,GillFireball)
            fb.direction=base+(i-(n-1)/2)*16
            fb.speed=8
        }
        gill_snd("hit")
    }
    if (atime==40) {
        element="ice"
        cnt=3
        if (phase>=3) cnt=5
        for (i=0;i<cnt;i+=1) {
            fb=instance_create(median(40,global.px+irandom_range(-160,160),760),-20,GillIceShard)
            fb.vspeed=9
        }
        if (phase>=2) instance_create(median(40,global.px,760),543,GillIcePillar)
        gill_snd("hit")
    }
    if (atime>=72) { action="none"; atime=0; cd=cdBase()+irandom(6) }
}

else if (action=="meteor") {
    if (atime>=10 && atime<34 && (atime mod 4 == 0)) {
        // concentracao: faiscas subindo
        p=instance_create(x+random_range(-40,40),y-20,GillParticle)
        p.image_blend=choose(c_red,c_orange,c_yellow)
        p.direction=-90+random_range(-20,20)
        p.speed=random_range(3,6)
        p.gravity=0.1
    }
    if (atime==34) {
        // invoca avisos em varias posicoes (sempre um perto do jogador)
        cnt=3
        if (phase>=5) cnt=4
        if (phase>=7) cnt=5
        tx=median(60,global.px,740)
        w=instance_create(tx,0,GillMeteorWarn)
        w.targetX=tx
        for (i=1;i<cnt;i+=1) {
            tx=irandom_range(2,24)*32
            tx=median(60,tx,740)
            w=instance_create(tx,0,GillMeteorWarn)
            w.targetX=tx
        }
        gill_snd("hit")
    }
    if (atime>=120) { action="none"; atime=0; cd=cdBase()+irandom(10) }
}
