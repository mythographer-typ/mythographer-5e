part = Parte

chapter = { $t ->
  *[sing] Capitolo
   [plur] Capitoli
   [short] Cap.
}

## Spell
casting-time = Tempo di Lancio
range = Gittata
component = { $t ->
  *[sing] Componente
   [plur] Componenti
}
duration = Durata

## Feat
prerequisite = Prerequisito

###############################################
##### Monster
## Contract (every locale must provide these messages):
##   gender   ($mtype)                            -> grammar token for the noun, passed back as $gender
##   creature ($mtype, $msize, $count, $gender)  -> "<size> <type>"
##   swarm    ($msize, $count, $gender, $inner)  -> "<size> swarm of <inner>"
##     $inner is a creature phrase the code already built (plural, with the swarm's creature size)
##     the code calls gender/swarm with mtype "swarm" and count 1
##   size-word      ($mtype, $msize, $count)     -> the size adjective alone, agreeing with the type
##   creature-sizes ($mtype, $count, $sizes)     -> "<sizes> <type>" for creatures with several sizes
##     $sizes is already joined by the code from size-word results ("Small or Medium")
## Helper messages (size, type, swarm-noun) may be restructured freely.

# Italian nouns are masculine (m) or feminine (f); the size adjective follows the noun
# and agrees with it in gender and number (Bestia Minuscola, Bestie Minuscole).

gender =
    { $mtype ->
        [aberration] f
        [beast] f
        [celestial] m
        [construct] m
        [dragon] m
        [elemental] m
        [fey] m
        [fiend] m
        [giant] m
        [humanoid] m
        [monstrosity] f
        [ooze] f
        [plant] f
        [undead] m
        [swarm] m
       *[other] f
    }

## Size: F D T S M L H G C V
# size-m / size-f: masculine / feminine adjective, singular/plural via $count

size-m =
    { $msize ->
        [F]
            { $count ->
                [one] Infinitesimale
               *[other] Infinitesimali
            }
        [D]
            { $count ->
                [one] Minuscolo
               *[other] Minuscoli
            }
        [T]
            { $count ->
                [one] Minuscolo
               *[other] Minuscoli
            }
        [S]
            { $count ->
                [one] Piccolo
               *[other] Piccoli
            }
        [M]
            { $count ->
                [one] Medio
               *[other] Medii
            }
        [L]
            { $count ->
                [one] Grande
               *[other] Grandi
            }
        [H]
            { $count ->
                [one] Enorme
               *[other] Enormi
            }
        [G]
            { $count ->
                [one] Mastodontico
               *[other] Mastodontici
            }
        [C]
            { $count ->
                [one] Colossale
               *[other] Colossali
            }
        [V]
            { $count ->
                [one] Variabile
               *[other] Variabili
            }
       *[other]
            { $count ->
                [one] Sconosciuto
               *[other] Sconosciuti
            }
    }

size-f =
    { $msize ->
        [F]
            { $count ->
                [one] Infinitesimale
               *[other] Infinitesimali
            }
        [D]
            { $count ->
                [one] Minuscola
               *[other] Minuscole
            }
        [T]
            { $count ->
                [one] Minuscola
               *[other] Minuscole
            }
        [S]
            { $count ->
                [one] Piccola
               *[other] Piccole
            }
        [M]
            { $count ->
                [one] Media
               *[other] Medie
            }
        [L]
            { $count ->
                [one] Grande
               *[other] Grandi
            }
        [H]
            { $count ->
                [one] Enorme
               *[other] Enormi
            }
        [G]
            { $count ->
                [one] Mastodontica
               *[other] Mastodontiche
            }
        [C]
            { $count ->
                [one] Colossale
               *[other] Colossali
            }
        [V]
            { $count ->
                [one] Variabile
               *[other] Variabili
            }
       *[other]
            { $count ->
                [one] Sconosciuta
               *[other] Sconosciute
            }
    }

## Type noun, singular/plural via $count

type =
    { $mtype ->
        [aberration]
            { $count ->
                [one] Aberrazione
               *[other] Aberrazioni
            }
        [beast]
            { $count ->
                [one] Bestia
               *[other] Bestie
            }
        [celestial]
            { $count ->
                [one] Celestiale
               *[other] Celestiali
            }
        [construct]
            { $count ->
                [one] Costrutto
               *[other] Costrutti
            }
        [dragon]
            { $count ->
                [one] Drago
               *[other] Draghi
            }
        [elemental]
            { $count ->
                [one] Elementale
               *[other] Elementali
            }
        [fey]
            { $count ->
                [one] Fatato
               *[other] Fatati
            }
        [fiend]
            { $count ->
                [one] Demone
               *[other] Demoni
            }
        [giant]
            { $count ->
                [one] Gigante
               *[other] Giganti
            }
        [humanoid]
            { $count ->
                [one] Umanoide
               *[other] Umanoidi
            }
        [monstrosity]
            { $count ->
                [one] Mostruosità
               *[other] Mostruosità
            }
        [ooze]
            { $count ->
                [one] Melma
               *[other] Melme
            }
        [plant]
            { $count ->
                [one] Pianta
               *[other] Piante
            }
        [undead]
            { $count ->
                [one] Non Morto
               *[other] Non Morti
            }
       *[other]
            { $count ->
                [one] Creatura
               *[other] Creature
            }
    }

swarm-noun =
    { $count ->
        [one] Sciame
       *[other] Sciami
    }

## Phrases: word order is decided here
# creature picks the adjective from $mtype, so it also works when $gender is not passed

creature = { type } { $mtype ->
        [aberration] { size-f }
        [beast] { size-f }
        [celestial] { size-m }
        [construct] { size-m }
        [dragon] { size-m }
        [elemental] { size-m }
        [fey] { size-m }
        [fiend] { size-m }
        [giant] { size-m }
        [humanoid] { size-m }
        [monstrosity] { size-f }
        [ooze] { size-f }
        [plant] { size-f }
        [undead] { size-m }
       *[other] { size-f }
    }

# size-word / creature-sizes: same agreement as creature, for monsters with several sizes
size-word = { $mtype ->
        [aberration] { size-f }
        [beast] { size-f }
        [celestial] { size-m }
        [construct] { size-m }
        [dragon] { size-m }
        [elemental] { size-m }
        [fey] { size-m }
        [fiend] { size-m }
        [giant] { size-m }
        [humanoid] { size-m }
        [monstrosity] { size-f }
        [ooze] { size-f }
        [plant] { size-f }
        [undead] { size-m }
       *[other] { size-f }
    }

creature-sizes = { type } { $sizes }

swarm = { swarm-noun } { $gender ->
        [f] { size-f }
       *[m] { size-m }
    } di { $inner }

### Alignment
L = Legale
N = Neutrale
NX = Neutrale
NY = Neutrale
C = Caotico
G = Buono
E = Malvagio
U = Non Allineato
A = Qualsiasi Allineamento

CGNYE = Qualsiasi Allineamento Caotico
LGNYE = Qualsiasi Allineamento Legale
NXGNYE = Qualsiasi Allineamento Neutrale
NXCGNYE = Qualsiasi Allineamento Non Legale
LNXGNYE = Qualsiasi Allineamento Non Caotico
LNXCNYE = Qualsiasi Allineamento Non Buono
LNXCG = Qualsiasi Allineamento Buono
LNXCGNY = Qualsiasi Allineamento Non Malvagio
LNXCE = Qualsiasi Allineamento Malvagio

### Speed
stype = 
   { $stype ->
      [walk] camminare
      [burrow] scavare
      [climb] arrampicarsi
      [fly] volare
      [swim] nuotare
      *[other] sconosciuto
   }

### Misc
dc = CD
armor-class = Classe Armatura
hit-points = Punti Vita
speed = Velocità

### Ability Score
str = { $t ->
   *[short] for
   [long] forza
}
dex = { $t ->
   *[short] des
   [long] destrezza
}
con = { $t ->
   *[short] cos
   [long] costituzione
}
int = { $t ->
   *[short] int
   [long] intelligenza
}
wis = { $t ->
   *[short] sag
   [long] saggezza
}
cha = { $t ->
   *[short] car
   [long] carisma
}

### Attacks
ms = Attacco Magico da Mischia
rs = Attacco Magico a Distanza
mw = Attacco con Arma da Mischia
rw = Attacco con Arma a Distanza
mwrw = Attacco con Arma da Mischia o a Distanza

recharge = Ricarica

### TRAITS
saving-throw = { $t ->
   [sing] Tiro Salvezza
   *[plur] Tiri Salvezza
}

skill = { $t ->
   *[sing] Abilità
   [plur] Abilità
   [acrobatics] acrobatica
   [animal] addestrare Animali
   [arcana] arcana
   [athletics] atletica
   [deception] inganno
   [history] storia
   [insight] intuito
   [intimidation] intimidire
   [investigation] indagare
   [medicine] medicina
   [nature] natura
   [perception] percezione
   [performance] intrattenere
   [persuasion] persuasione
   [religion] religione
   [sleightofhand] rapidità di mano
   [stealth] furtività
   [survival] sopravvivenza
}

senses = { $t ->
   *[sing] Senso
   [plur] Sensi
   [blindsight] vista cieca
   [darkvision] visione al buio
   [tremorsense] percezione tellurica
   [truesight] vista vera
   [passive] percezione passiva
}

languages = { $t ->
   *[sing] Lingua
   [plur] Lingue
   [X] Qualsiasi (a scelta)
   [XX] Tutte
   [CS] Non Parla le Lingue Conosciute
   [LF] Lingue Conosciute in Vita
   [TP] Telepatia
   [OTH] Altro
   [AB] Abissale
   [AQ] Aquan
   [AU] Auran
   [C] Comune
   [CE] Celestiale
   [CSL] Linguaggio dei Segni Comune
   [D] Nanico
   [DR] Draconico
   [DS] Linguaggio delle Profondità
   [DU] Druidico
   [E] Elfico
   [G] Gnomesco
   [GI] Gigante
   [GO] Goblin
   [GTH] Gith
   [H] Halfling
   [I] Infernale
   [IG] Ignan
   [O] Orchesco
   [P] Primordiale
   [S] Silvano
   [T] Terran
   [TC] Gergo dei Ladri
   [U] Sottocomune
}

damage-type = { $t ->
   [acid] acido
   [bludgeoning] contundente
   [cold] freddo
   [fire] fuoco
   [force] forza
   [lightning] fulmine
   [necrotic] necrotico
   [piercing] perforante
   [poison] veleno
   [psychic] psichico
   [radiant] radiante
   [slashing] tagliente
   [thunder] tuono
   *[other] altro danno
}

vulnerable = { $t ->
  *[sing] Vulnerabilità ai Danni
   [plur] Vulnerabilità ai Danni
}

resist = { $t ->
  *[sing] Resistenza ai Danni
   [plur] Resistenza ai Danni
} 

immune = { $t ->
   *[sing] Immunità ai Danni
    [plur] Immunità ai Danni
}

data-condition = { $t -> 
   [blinded] accecato
   [charmed] affascinato
   [deafened] assordato
   [exhaustion] indebolimento
   [frightened] spaventato
   [grappled] afferrato
   [incapacitated] incapacitato
   [invisible] invisibile
   [paralyzed] paralizzato
   [petrified] pietrificato
   [poisoned] avvelenato
   [prone] prono
   [restrained] trattenuto
   [stunned] stordito
   [unconscious] privo di sensi
   [disease] malattia
   *[other] altra condizione
} 

condition-immune = { $t ->
  *[sing] Immunità alle Condizioni
   [plur] Immunità alle Condizioni
}

in-lair = o {$experience} PE nella tana

# 3 PE 700, o 1800 se parte di una congrega
coven = o {$cr} ({$exp} PE) se parte di una congrega.
xp = PE
cr = Sfida
proficiency-bonus = BC

################################################
#### Actions | Reactions | Bonus | Legendary
action = Azioni
reaction = Reazioni
bonus = Azioni Bonus
legendary = Azioni Leggendarie

legendary-header = Usi di Azione Leggendaria: {$amount}. Subito dopo il turno di un'altra creatura, {$shortName} può spendere un uso per effettuare una delle azioni seguenti. {$shortName} recupera tutti gli usi spesi all'inizio di ogni suo turno.

legendary-header-lair = Usi di Azione Leggendaria: {$amount} ({$lairAmount} nella Tana). Subito dopo il turno di un'altra creatura, {$shortName} può spendere un uso per effettuare una delle azioni seguenti. {$shortName} recupera tutti gli usi spesi all'inizio di ogni suo turno.

attack = Attacco
to-hit = per colpire
hit = Colpito
or = o
when = quando

## Innate
innate-spellcasting = Incantesimi Innati
at-will = A volontà
day-each = ogni giorno
day = al Giorno

## Spellcasting
spellcasting = Incantesimi
cantrips = Trucchetti (a volontà)

slot = { $t ->
  *[sing] slot
   [plur] slot
}

level = { $n ->
   *[other] { $n }° livello
}

spell-type = { $t ->
   [constant] costante
   [will] A volontà
   [ritual] Rituale
   *[other] Errore di traduzione nel tipo di incantesimo
}

# $t: frequency key from the data, $n: how many uses (a number)
spell-frequency = { $t ->
   [rest] { $n }/riposo
   [restLong] { $n }/riposo lungo
   [daily] { $n }/giorno
   [weekly] { $n }/settimana
   [monthly] { $n }/mese
   [yearly] { $n }/anno
   [charges] { $n ->
      [one] { $n } carica
      *[other] { $n } cariche
   }
   [legendary] { $n ->
      [one] { $n } azione leggendaria
      *[other] { $n } azioni leggendarie
   }
   *[other] Errore di traduzione nella frequenza dell'incantesimo
}

# "1e", "2e", ...: the same frequency, applied to each listed spell ("1/day each")
spell-frequency-each = { spell-frequency } { each }

each = ciascuno

## Bonus Action
bonus-actions = Azioni Bonus

## Legendary Action
legendary-actions = Azioni Leggendarie
