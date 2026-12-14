module demo.CharacterLiterals

import java.lang.Character

function main = |args| {
  let letter = 'A'
  let omega = 'Ω'
  let letterCode = Character.codePointAt(letter: toString(), 0)
  let omegaCode = Character.codePointAt(omega: toString(), 0)
  println([letterCode, omegaCode])
}
