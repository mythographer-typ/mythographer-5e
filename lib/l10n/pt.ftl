part = Parte

chapter = { $t ->
  *[sing] Capítulo
   [plur] Capítulos
   [short] Cap.
}

## Spell
casting-time = Tempo de Conjuração
range = Alcance
component = { $t ->
  *[sing] Componente
   [plur] Componentes
}
duration = Duração

## Feat
prerequisite = Pré-requisito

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

# Portuguese nouns are masculine (m) or feminine (f); the size adjective follows the noun
# and agrees with it in gender and number (Besta Miúda, Bestas Miúdas).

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
                [one] Ínfimo
               *[other] Ínfimos
            }
        [D]
            { $count ->
                [one] Diminuto
               *[other] Diminutos
            }
        [T]
            { $count ->
                [one] Miúdo
               *[other] Miúdos
            }
        [S]
            { $count ->
                [one] Pequeno
               *[other] Pequenos
            }
        [M]
            { $count ->
                [one] Médio
               *[other] Médios
            }
        [L]
            { $count ->
                [one] Grande
               *[other] Grandes
            }
        [H]
            { $count ->
                [one] Enorme
               *[other] Enormes
            }
        [G]
            { $count ->
                [one] Descomunal
               *[other] Descomunais
            }
        [C]
            { $count ->
                [one] Colossal
               *[other] Colossais
            }
        [V]
            { $count ->
                [one] Variável
               *[other] Variáveis
            }
       *[other]
            { $count ->
                [one] Desconhecido
               *[other] Desconhecidos
            }
    }

size-f =
    { $msize ->
        [F]
            { $count ->
                [one] Ínfima
               *[other] Ínfimas
            }
        [D]
            { $count ->
                [one] Diminuta
               *[other] Diminutas
            }
        [T]
            { $count ->
                [one] Miúda
               *[other] Miúdas
            }
        [S]
            { $count ->
                [one] Pequena
               *[other] Pequenas
            }
        [M]
            { $count ->
                [one] Média
               *[other] Médias
            }
        [L]
            { $count ->
                [one] Grande
               *[other] Grandes
            }
        [H]
            { $count ->
                [one] Enorme
               *[other] Enormes
            }
        [G]
            { $count ->
                [one] Descomunal
               *[other] Descomunais
            }
        [C]
            { $count ->
                [one] Colossal
               *[other] Colossais
            }
        [V]
            { $count ->
                [one] Variável
               *[other] Variáveis
            }
       *[other]
            { $count ->
                [one] Desconhecida
               *[other] Desconhecidas
            }
    }

## Type noun, singular/plural via $count

type =
    { $mtype ->
        [aberration]
            { $count ->
                [one] Aberração
               *[other] Aberrações
            }
        [beast]
            { $count ->
                [one] Besta
               *[other] Bestas
            }
        [celestial]
            { $count ->
                [one] Celestial
               *[other] Celestiais
            }
        [construct]
            { $count ->
                [one] Constructo
               *[other] Constructos
            }
        [dragon]
            { $count ->
                [one] Dragão
               *[other] Dragões
            }
        [elemental]
            { $count ->
                [one] Elemental
               *[other] Elementais
            }
        [fey]
            { $count ->
                [one] Feérico
               *[other] Feéricos
            }
        [fiend]
            { $count ->
                [one] Corruptor
               *[other] Corruptores
            }
        [giant]
            { $count ->
                [one] Gigante
               *[other] Gigantes
            }
        [humanoid]
            { $count ->
                [one] Humanoide
               *[other] Humanoides
            }
        [monstrosity]
            { $count ->
                [one] Monstruosidade
               *[other] Monstruosidades
            }
        [ooze]
            { $count ->
                [one] Gosma
               *[other] Gosmas
            }
        [plant]
            { $count ->
                [one] Planta
               *[other] Plantas
            }
        [undead]
            { $count ->
                [one] Morto-vivo
               *[other] Mortos-vivos
            }
       *[other]
            { $count ->
                [one] Criatura
               *[other] Criaturas
            }
    }

swarm-noun =
    { $count ->
        [one] Enxame
       *[other] Enxames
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
    } de { $inner }

### Alignment
L = Leal
N = Neutro
NX = Neutro
NY = Neutro
C = Caótico
G = Bom
E = Mau
U = Sem Alinhamento
A = Qualquer Alinhamento

CGNYE = Qualquer Alinhamento Caótico
LGNYE = Qualquer Alinhamento Leal
NXGNYE = Qualquer Alinhamento Neutro
NXCGNYE = Qualquer Alinhamento Não-Leal
LNXGNYE = Qualquer Alinhamento Não-Caótico
LNXCNYE = Qualquer Alinhamento Não-Bom
LNXCG = Qualquer Alinhamento Bom
LNXCGNY = Qualquer Alinhamento Não-Mau
LNXCE = Qualquer Alinhamento Mau

### Speed
stype =
   { $stype ->
      [walk] caminhar
      [burrow] escavar
      [climb] escalar
      [fly] voar
      [swim] nadar
      *[other] desconhecido
   }

### Misc
dc = CD
armor-class = Classe de Armadura
hit-points = Pontos de Vida
speed = Deslocamento

### Ability Score
str = { $t ->
   *[short] FOR
   [long] força
}
dex = { $t ->
   *[short] DES
   [long] destreza
}
con = { $t ->
   *[short] CON
   [long] constituição
}
int = { $t ->
   *[short] INT
   [long] inteligência
}
wis = { $t ->
   *[short] SAB
   [long] sabedoria
}
cha = { $t ->
   *[short] CAR
   [long] carisma
}

### Attacks
ms = Ataque Mágico Corpo a Corpo
rs = Ataque Mágico à Distância
mw = Ataque com Arma Corpo a Corpo
rw = Ataque com Arma à Distância
mwrw = Ataque com Arma Corpo a Corpo ou à Distância

recharge = Recarga

### TRAITS
saving-throw = { $t ->
   [sing] Teste de Resistência
   *[plur] Testes de Resistência
}

skill = { $t ->
   *[sing] Perícia
   [plur] Perícias
   [acrobatics] acrobacia
   [animal] adestrar animais
   [arcana] arcanismo
   [athletics] atletismo
   [deception] enganação
   [history] história
   [insight] intuição
   [intimidation] intimidação
   [investigation] investigação
   [medicine] medicina
   [nature] natureza
   [perception] percepção
   [performance] atuação
   [persuasion] persuasão
   [religion] religião
   [sleightofhand] prestidigitação
   [stealth] furtividade
   [survival] sobrevivência
}

senses = { $t ->
   *[sing] Sentido
   [plur] Sentidos
   [blindsight] visão às cegas
   [darkvision] visão no escuro
   [tremorsense] sentido sísmico
   [truesight] visão verdadeira
   [passive] percepção passiva
}

 
languages = { $t ->
   *[sing] Idioma
   [plur] Idiomas
   [X] Qualquer (Escolha)
   [XX] Todos
   [CS] Não Fala Idiomas Conhecidos
   [LF] Idiomas Conhecidos em Vida
   [TP] Telepatia
   [OTH] Outro
   [AB] Abissal
   [AQ] Aquan
   [AU] Auran
   [C] Comum
   [CE] Celestial
   [CSL] Linguagem de Sinais Comum
   [D] Anão
   [DR] Dracônico
   [DS] Fala Profunda
   [DU] Druídico
   [E] Élfico
   [G] Gnômico
   [GI] Gigante
   [GO] Goblin
   [GTH] Gith
   [H] Halfling
   [I] Infernal
   [IG] Ignan
   [O] Orc
   [P] Primordial
   [S] Silvestre
   [T] Terran
   [TC] Gíria de Ladrão
   [U] Subcomum
}

damage-type = { $t ->
   [acid] ácido
   [bludgeoning] concussão
   [cold] frio
   [fire] fogo
   [force] energia
   [lightning] elétrico
   [necrotic] necrótico
   [piercing] perfurante
   [poison] veneno
   [psychic] psíquico
   [radiant] radiante
   [slashing] cortante
   [thunder] trovão
   *[other] outro dano
}

vulnerable = { $t ->
  *[sing] Vulnerabilidade a Dano
   [plur] Vulnerabilidades a Dano
}

resist = { $t ->
  *[sing] Resistência a Dano
   [plur] Resistências a Dano
}

immune = { $t ->
   *[sing] Imunidade a Dano
    [plur] Imunidades a Dano
}

data-condition = { $t ->
   [blinded] cego
   [charmed] enfeitiçado
   [deafened] surdo
   [exhaustion] exaustão
   [frightened] amedrontado
   [grappled] agarrado
   [incapacitated] incapacitado
   [invisible] invisível
   [paralyzed] paralisado
   [petrified] petrificado
   [poisoned] envenenado
   [prone] caído
   [restrained] contido
   [stunned] atordoado
   [unconscious] inconsciente
   [disease] doença
   *[other] outra condição
}

condition-immune = { $t ->
  *[sing] Imunidade a Condição
   [plur] Imunidades a Condições
}

in-lair = ou {$experience} XP no covil

# 3 XP 700, ou 1800 quando parte de um conciliábulo
coven = ou {$cr} ({$exp} XP) quando parte de um conciliábulo.
xp = XP
cr = ND
proficiency-bonus = BP

################################################
#### Actions | Reactions | Bonus | Legendary
action = Ações
reaction = Reações
bonus = Ações Bônus
legendary = Ações Lendárias

legendary-header = Usos de Ação Lendária: {$amount}. Imediatamente após o turno de outra criatura, {$shortName} pode gastar um uso para realizar uma das ações a seguir. {$shortName} recupera todos os usos gastos no início de cada um de seus turnos.

legendary-header-lair = Usos de Ação Lendária: {$amount} ({$lairAmount} no Covil). Imediatamente após o turno de outra criatura, {$shortName} pode gastar um uso para realizar uma das ações a seguir. {$shortName} recupera todos os usos gastos no início de cada um de seus turnos.

attack = Ataque
to-hit = para acertar
hit = Acerto
or = ou
when = quando

## Innate
innate-spellcasting = Conjuração Inata
at-will = À vontade
day-each = por dia cada
day = por dia

## Spellcasting
spellcasting = Conjuração
cantrips = Truques (à vontade)

slot = { $t ->
  *[sing] espaço
   [plur] espaços
}

level = { $n ->
   *[other] { $n }° nível
}

spell-type = { $t ->
   [constant] constante
   [will] À vontade
   [ritual] Ritual
   *[other] Erro de tradução no tipo de magia
}

# $t: frequency key from the data, $n: how many uses (a number)
spell-frequency = { $t ->
   [rest] { $n }/descanso
   [restLong] { $n }/descanso longo
   [daily] { $n }/dia
   [weekly] { $n }/semana
   [monthly] { $n }/mês
   [yearly] { $n }/ano
   [charges] { $n ->
      [one] { $n } carga
      *[other] { $n } cargas
   }
   [legendary] { $n ->
      [one] { $n } ação lendária
      *[other] { $n } ações lendárias
   }
   *[other] Erro de tradução na frequência da magia
}

# "1e", "2e", ...: the same frequency, applied to each listed spell ("1/day each")
spell-frequency-each = { spell-frequency } { each }

each = cada

## Bonus Action
bonus-actions = Ações Bônus

## Legendary Action
legendary-actions = Ações Lendárias
