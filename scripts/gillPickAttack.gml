/// gillPickAttack()
// Escolhe um ataque elemental basico (fire/ice/combo) e inicia o windup.
// Roda no contexto do Gill: escreve action, element e atime.
var r;
r=irandom(99)
if (phase>=3) {
    if (r<25) { action="fireball"; element="fire" }
    else if (r<50) { action="ice"; element="ice" }
    else { action="combo"; element="fire" }
} else if (phase>=2) {
    if (r<30) { action="fireball"; element="fire" }
    else if (r<60) { action="ice"; element="ice" }
    else { action="combo"; element="fire" }
} else {
    if (r<50) { action="fireball"; element="fire" }
    else if (r<95) { action="ice"; element="ice" }
    else { action="combo"; element="fire" }
}
atime=0
