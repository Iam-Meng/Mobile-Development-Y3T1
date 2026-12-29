enum Ingredient {
  egg(label: 'Egg', emoji: '🥚'),
  rice(label: 'Rice', emoji: '🍚'),
  beef(label: 'Beef', emoji: '🥩'),
  carrot(label: 'Carrot', emoji: '🥕'),
  onion(label: 'Onion', emoji: '🧅'),
  cheese(label: 'Cheese', emoji: '🧀');

  const Ingredient({required this.emoji, required this.label});

  final String label;
  final String emoji;
}
