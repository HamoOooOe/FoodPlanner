import '../../domain/models/models.dart';

/// Shared in-memory fixtures used by every fake repository.
///
/// Keep this file small and realistic: it mirrors TheMealDB shapes so screens
/// built against the fakes behave the same once the real repository is wired.
abstract final class FakeData {
  /// Signed-in user shown by the Profile tab until real auth lands.
  static const UserEntity mockUser = UserEntity(
    id: 'mock-uid',
    email: 'mohamed@example.com',
    displayName: 'Mohamed',
  );

  static const List<Category> categories = <Category>[
    Category(
      id: '1',
      name: 'Beef',
      thumbnail: 'https://www.themealdb.com/images/category/beef.png',
      description: 'Beef is the culinary name for meat from cattle.',
    ),
    Category(
      id: '2',
      name: 'Chicken',
      thumbnail: 'https://www.themealdb.com/images/category/chicken.png',
      description: 'Chicken is a type of domesticated fowl.',
    ),
    Category(
      id: '3',
      name: 'Dessert',
      thumbnail: 'https://www.themealdb.com/images/category/dessert.png',
      description: 'Sweet dishes served at the end of a meal.',
    ),
    Category(
      id: '4',
      name: 'Seafood',
      thumbnail: 'https://www.themealdb.com/images/category/seafood.png',
      description: 'Fish and shellfish dishes.',
    ),
  ];

  static const List<Area> areas = <Area>[
    Area(name: 'Egyptian'),
    Area(name: 'Italian'),
    Area(name: 'Japanese'),
    Area(name: 'Mexican'),
  ];

  static const List<Meal> meals = <Meal>[
    Meal(
      id: '52772',
      name: 'Teriyaki Chicken Casserole',
      category: 'Chicken',
      area: 'Japanese',
      instructions:
          'Preheat oven to 350 degrees F.\r\nMix the sauce ingredients.\r\n'
          'Bake the chicken and vegetables until cooked through.',
      thumbnail:
          'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
      youtubeUrl: 'https://www.youtube.com/watch?v=4aZr5hZXP_s',
      ingredients: <IngredientMeasure>[
        IngredientMeasure(name: 'Soy Sauce', measure: '3/4 cup'),
        IngredientMeasure(name: 'Chicken Breasts', measure: '2'),
        IngredientMeasure(name: 'Rice', measure: '3 cups'),
      ],
      tags: <String>['Meat', 'Casserole'],
    ),
    Meal(
      id: '52959',
      name: 'Baked salmon with fennel & tomatoes',
      category: 'Seafood',
      area: 'British',
      instructions: 'Heat oven to 180C.\r\nRoast the fennel, then add salmon.',
      thumbnail: 'https://www.themealdb.com/images/media/meals/1548772327.jpg',
      ingredients: <IngredientMeasure>[
        IngredientMeasure(name: 'Salmon', measure: '2 fillets'),
        IngredientMeasure(name: 'Fennel', measure: '1 bulb'),
        IngredientMeasure(name: 'Tomatoes', measure: '4'),
      ],
    ),
    Meal(
      id: '52893',
      name: 'Apple & Blackberry Crumble',
      category: 'Dessert',
      area: 'British',
      instructions: 'Rub butter into flour, top the fruit, bake 40 minutes.',
      thumbnail:
          'https://www.themealdb.com/images/media/meals/xvsurr1511719182.jpg',
      ingredients: <IngredientMeasure>[
        IngredientMeasure(name: 'Plain Flour', measure: '120g'),
        IngredientMeasure(name: 'Apple', measure: '300g'),
        IngredientMeasure(name: 'Blackberries', measure: '150g'),
      ],
    ),
    Meal(
      id: '52874',
      name: 'Beef and Mustard Pie',
      category: 'Beef',
      area: 'British',
      instructions: 'Brown the beef, add mustard and stock, cover with pastry.',
      thumbnail:
          'https://www.themealdb.com/images/media/meals/sytuqu1511553755.jpg',
      ingredients: <IngredientMeasure>[
        IngredientMeasure(name: 'Beef', measure: '1kg'),
        IngredientMeasure(name: 'Mustard', measure: '2 tbs'),
      ],
    ),
    Meal(
      id: '53013',
      name: 'Big Mac',
      category: 'Beef',
      area: 'American',
      instructions: 'Grill the patties and assemble the burger.',
      thumbnail:
          'https://www.themealdb.com/images/media/meals/urzj1d1587670726.jpg',
      ingredients: <IngredientMeasure>[
        IngredientMeasure(name: 'Minced Beef', measure: '400g'),
        IngredientMeasure(name: 'Burger Buns', measure: '4'),
      ],
    ),
  ];

  static MealSummary summaryOf(Meal meal) =>
      MealSummary(id: meal.id, name: meal.name, thumbnail: meal.thumbnail);

  static List<MealSummary> get summaries =>
      meals.map(summaryOf).toList(growable: false);
}
