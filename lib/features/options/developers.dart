/// A team member shown on the About screen.
class Developer {
  const Developer(this.name, this.role);

  final String name;
  final String role;
}

/// The five developers of Food Planner (DEPI graduation project).
const List<Developer> kDevelopers = <Developer>[
  Developer('Mohamed', 'Tech Lead, Setup & Release'),
  Developer('Abd Alrahman', 'Authentication & Meal Details'),
  Developer('Mina', 'Data, Favorites & Sync'),
  Developer('Youssef', 'Home, Planner & UI Kit'),
  Developer('Amr', 'Search & Meal Lists'),
];
