class FoodSafetyRule {
  const FoodSafetyRule({
    required this.hours,
    required this.title,
    required this.description,
  });

  final int hours;
  final String title;
  final String description;
}

class FoodKeepDiscardItem {
  const FoodKeepDiscardItem({
    required this.foodItem,
    required this.keepCondition,
    required this.discardCondition,
  });

  final String foodItem;
  final String keepCondition;
  final String discardCondition;
}

class FoodSafetyService {
  static const List<FoodSafetyRule> rules = [
    FoodSafetyRule(
      hours: 4,
      title: '4-Hour Refrigerator Rule',
      description:
          'A closed refrigerator keeps food safe for up to 4 hours without power. Keep the door shut.',
    ),
    FoodSafetyRule(
      hours: 24,
      title: '24-Hour Half-Full Freezer Rule',
      description:
          'A half-full freezer holds safe temperatures for about 24 hours if kept closed.',
    ),
    FoodSafetyRule(
      hours: 48,
      title: '48-Hour Full Freezer Rule',
      description:
          'A full freezer maintains safe freezing temperatures for up to 48 hours when unopened.',
    ),
  ];

  static const List<FoodKeepDiscardItem> keepVsDiscardTable = [
    FoodKeepDiscardItem(
      foodItem: 'Meat, Poultry, Seafood',
      keepCondition: 'Still contains ice crystals or held ≤ 4°C (40°F)',
      discardCondition: 'Held above 4°C (40°F) for more than 2 hours',
    ),
    FoodKeepDiscardItem(
      foodItem: 'Milk, Cream, Soft Cheese',
      keepCondition: 'Outage under 4 hours in closed fridge (≤ 4°C)',
      discardCondition: 'Held above 4°C (40°F) for 2+ hours',
    ),
    FoodKeepDiscardItem(
      foodItem: 'Hard Cheese & Butter',
      keepCondition: 'Safe at room temp for 24–48 hours if wrapped',
      discardCondition: 'Shows mold, sour odor, or melted separation',
    ),
    FoodKeepDiscardItem(
      foodItem: 'Eggs & Egg Dishes',
      keepCondition: 'Held ≤ 4°C (40°F) for under 4 hours',
      discardCondition: 'Held above 4°C (40°F) for 2+ hours',
    ),
    FoodKeepDiscardItem(
      foodItem: 'Cut Fruits & Cooked Veggies',
      keepCondition: 'Held ≤ 4°C (40°F) for under 4 hours',
      discardCondition: 'Held above 4°C (40°F) for 2+ hours',
    ),
    FoodKeepDiscardItem(
      foodItem: 'Bread, Whole Fruit, Peanut Butter',
      keepCondition: 'Safe at room temperature',
      discardCondition: 'Discard only if mold or spoilage appears',
    ),
  ];

  static String evaluateElapsedHours(double elapsedHours) {
    if (elapsedHours <= 4) {
      return 'SAFE (≤ 4h): Closed refrigerator & freezer items remain safe.';
    } else if (elapsedHours <= 24) {
      return 'CAUTION (4–24h): Discard perishable fridge items; half-full & full freezers still hold.';
    } else if (elapsedHours <= 48) {
      return 'WARNING (24–48h): Only a full, unopened freezer with ice crystals may still be safe.';
    } else {
      return 'CRITICAL (> 48h): Discard all thawed perishables held above 4°C (40°F).';
    }
  }
}
