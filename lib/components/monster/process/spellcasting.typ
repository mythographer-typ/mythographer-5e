// 14/02/2026
// https://github.com/TheGiddyLimit/5etools-utils/blob/master/schema/site/entry.json
// Possible `spellcasting` data entries are as follows:
//
// array:
//   > dict:
//      > name: str -- required
//      > type: str -- required
//      > headerEntries: array: str
//      > constant: _arrayOfSpell
//      > will: _arrayOfSpell
//      > ritual: _arrayOfSpell
//      > rest: entrySpellcasting_frequency
//      > restLong: entrySpellcasting_frequency
//      > daily: entrySpellcasting_frequency
//      > weekly: entrySpellcasting_frequency
//      > monthly: entrySpellcasting_frequency
//      > yearly: entrySpellcasting_frequency
//      > charges: entrySpellcasting_frequency
//      > recharge: entrySpellcasting_recharge
//      > legendary: entrySpellcasting_frequency
//      > spells: dict:
//      >    > `0` (cantrips) array: str
//      >    > others: entrySpellcasting_level1to9
//      > footerEntries: array: str


// _arrayOfSpell
// array:
//    > str
//    > dict:
//        > `entry`: str -- required
//        > `hidden`: bool -- required


// entrySpellcasting_frequency
// dict:
//    "1", "2", ... "9", "1e", ..., "9e": _arrayOfSpell


// entrySpellcasting_recharge
// dict:
//    "1", ..., "6": _arrayOfSpell

// entrySpellcasting_level1to9
// dict:
//    > `lower`: int
//    > `slots`: int
//    > `spells`: array: string - required

////////////////////////////////////////////////////////////////////////////////////////////

#import "../../../external.typ": get, transl
#import "regex.typ"


// _arrayOfSpell
#let array-of-spell(body) = {
  assert(type(body) == array, message: "`array-of-spell` - only `array` is supported.")

  // Map the array of "anything" to content. Comma separated.
  let mapped-spells = body.map(entry => {
    assert(
      type(entry) == str or type(entry) == dictionary,
      message: "`array-of-spell` - Spell entries can be either `str` or `dict`.",
    )

    if type(entry) == str {
      [#entry]
    } else if type(entry) == dictionary {
      assert(
        entry.keys().contains("entry") and entry.keys().contains("hidden"),
        message: "`array-of-spell` -Spell dict entries require both `entry` and `hidden` keys to be present. ",
      )

      // TODO: check hidden effect
      [#entry #hidden]
    }
  })

  return mapped-spells.join(", ")
}

#let show-base-array-of-spell(key, body) = {
  let key = transl("spell-type", t: key)
  return [#strong(key): #array-of-spell(body)#linebreak()]
}

// entrySpellcasting_frequency
// Note: "x" means x/<frequency>, while "xe" means x/<frequency> each (e.g. "3e" under `daily` -> "3/day each")
// `frequency` is the parent key: rest, restLong, daily, weekly, monthly, yearly, charges, legendary
#let entry-spellcasting-frequency(frequency, body) = {
  assert(type(body) == dictionary, message: "`entry-spellcasting-frequency` - only `dict` is supported.")

  // `regex` is shadowed by the local regex.typ module import, so check against the key list
  let valid-keys = range(1, 10).map(str) + range(1, 10).map(n => str(n) + "e")

  let spells = ()
  for (key, value) in body.pairs() {
    assert(
      key in valid-keys,
      message: "`entry-spellcasting-frequency` - invalid key `" + key + "`, expected 1-9 or 1e-9e.",
    )

    let each = key.ends-with("e")
    let n = int(key.trim("e"))
    let label = transl(if each { "spell-frequency-each" } else { "spell-frequency" }, t: frequency, n: n)
    spells.push([#label: #array-of-spell(value)#linebreak()])
  }

  return [#spells.join("")]
}


// entrySpellcasting_recharge
// "5" -> "Recharge 5-6", "6" -> "Recharge 6" (same format as `{@recharge}` in regex.typ)
#let entry-spellcasting-recharge(body) = {
  assert(type(body) == dictionary, message: "`entry-spellcasting-recharge` - only `dict` is supported.")

  let spells = ()
  for (key, value) in body.pairs() {
    assert(
      key in ("1", "2", "3", "4", "5", "6"),
      message: "`entry-spellcasting-recharge` - invalid key `" + key + "`, expected 1-6.",
    )

    let span = if key == "6" { "6" } else { key + "-6" }
    spells.push([#transl("recharge") #span: #array-of-spell(value)#linebreak()])
  }

  return [#spells.join("")]
}


// entrySpellcasting_level1to9
#let entry-spellcasting-level1to9(body) = {
  let spells = ()
  let keys = body.keys()

  for (name, value) in body {
    let iter-spells = emph(value.spells.join(", "))

    if name == "0" {
      // Cantrips
      spells.push([#strong[#transl("cantrips"):] #iter-spells])
    } else {
      // Spells
      if value.keys().contains("lower") and value.keys().contains("slots") {
        panic("At the moment i have no idea on how this should be shown :(")
      } else if value.keys().contains("slots") {
        spells.push(
          [#strong[#transl("level", n: (name)) (#value.slots #transl("slot", t: "slots"))]: #iter-spells],
        )
      } else {
        spells.push([#transl("level", n: (name)): #iter-spells])
      }
    }
  }

  return spells.join([#linebreak()])
}


#let process-spells(body) = {
  if not body.keys().contains("spellcasting") { return }
  if body.spellcasting == none { return }
  assert(type(body.spellcasting) == array, message: "Spellcasting can be only `array`.")

  let spellcasting = body.spellcasting

  let spells = ()
  for spell-block in spellcasting {
    let current-spell = ()
    let keys = spell-block.keys()

    assert(keys.contains("name") and keys.contains("type"), message: "`name` and `type` are required")

    // name, header
    current-spell.push([==== #spell-block.name ])
    if keys.contains("headerEntries") {
      current-spell.push([#spell-block.headerEntries.join(" ")#linebreak()#v(4pt)])
    } else { current-spell.push([#linebreak()]) }

    // _arrayOfSpell
    if keys.contains("constant") { current-spell.push(show-base-array-of-spell("constant", spell-block.constant)) }
    if keys.contains("will") { current-spell.push(show-base-array-of-spell("will", spell-block.will)) }
    if keys.contains("ritual") { current-spell.push(show-base-array-of-spell("ritual", spell-block.ritual)) }

    // entrySpellcasting_frequency + recharge
    if keys.contains("rest") { current-spell.push(entry-spellcasting-frequency("rest", spell-block.rest)) }
    if keys.contains("restLong") { current-spell.push(entry-spellcasting-frequency("restLong", spell-block.restLong)) }
    if keys.contains("daily") { current-spell.push(entry-spellcasting-frequency("daily", spell-block.daily)) }
    if keys.contains("weekly") { current-spell.push(entry-spellcasting-frequency("weekly", spell-block.weekly)) }
    if keys.contains("monthly") { current-spell.push(entry-spellcasting-frequency("monthly", spell-block.monthly)) }
    if keys.contains("yearly") { current-spell.push(entry-spellcasting-frequency("yearly", spell-block.yearly)) }
    if keys.contains("charges") { current-spell.push(entry-spellcasting-frequency("charges", spell-block.charges)) }
    if keys.contains("recharge") { current-spell.push(entry-spellcasting-recharge(spell-block.recharge)) }
    if keys.contains("legendary") {
      current-spell.push(entry-spellcasting-frequency("legendary", spell-block.legendary))
    }

    // spells
    if keys.contains("spells") { current-spell.push(entry-spellcasting-level1to9(spell-block.spells)) }

    current-spell.push([#v(0pt)])
    current-spell = current-spell.join("")
    spells.push(current-spell)
  }

  return spells.join()
}
