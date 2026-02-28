class Cviceni {
  final String id;
  final String name;

  Cviceni({required this.id, required this.name});
}

final List<Cviceni> availableExercises = [
  Cviceni(id: 'up_down', name: '🔼 Pohyb nahoru a dolů 🔼'),
  Cviceni(id: 'left_right', name: '⬅️ Pohyb vlevo-vpravo ➡️'),
  Cviceni(id: 'circle', name: '👀 Kroužení očima 👀'),
  Cviceni(id: 'diagonal_1', name: '↗️ Diagonála 1 ↗️'),
  Cviceni(id: 'diagonal_2', name: '↖️ Diagonála 2 ↖️'),
  Cviceni(id: 'square', name: '🔲 Pohyb po čtverci 🔲'),
  Cviceni(id: 'infinity', name: '♾️ Osmička ♾️'),
  Cviceni(id: 'zigzag', name: '📉 Cik-cak pohyb 📉'),
  Cviceni(id: 'expand', name: '🔘 Přibližování a oddalování 🔘'),
  Cviceni(id: 'spiral', name: '🌀 Spirála 🌀'),
  Cviceni(id: 'fast_left_right', name: '↔️ Rychlé kmitání do stran ↔️'),
  Cviceni(id: 'u_shape', name: '↪️ Pohyb do tvaru U ↪️'),
  Cviceni(id: 'wave', name: '🌊 Vlna 🌊'),
  Cviceni(id: 'fast_blinking', name: '😉 Rychlé mrkání 😉'),
  Cviceni(id: 'hourglass', name: '⌛ Hodinky ⌛'),
  Cviceni(id: 'relax', name: '😌 Relax 😌'),
  Cviceni(id: 'tenis', name: '🎾 Oční tenis 🎾'),
  Cviceni(id: 'palming', name: '🫣 Palming 🫣'),
  Cviceni(id: 'rhombus', name: '🔶 Kosočtverec 🔶'),
  Cviceni(id: 'random', name: '🎯 Náhodný bod 🎯'),
  Cviceni(id: 'cross', name: ' ❌ Kříž ❌')
];