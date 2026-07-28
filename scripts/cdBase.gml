/// cdBase()
// Cooldown base (em frames) entre uma acao e outra do Gill, por fase.
// Fase final = bem agressivo (intervalo curto).
if (phase>=7) return 30
if (phase>=5) return 40
if (phase>=4) return 46
if (phase>=3) return 52
if (phase>=2) return 60
return 72
