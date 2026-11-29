import 'package:flutter_test/flutter_test.dart';
import 'package:home_food_menu/main.dart';
import 'package:home_food_menu/marathi_names.dart';
import 'package:home_food_menu/festivals.dart';

void main() {
  test('Monday, Thursday and Saturday are strict vegetarian days', () {
    expect(MenuPlanner.isStrictVeg(DateTime(2026, 11, 23)), isTrue);
    expect(MenuPlanner.isStrictVeg(DateTime(2026, 11, 26)), isTrue);
    expect(MenuPlanner.isStrictVeg(DateTime(2026, 11, 28)), isTrue);
    expect(MenuPlanner.isStrictVeg(DateTime(2026, 11, 24)), isFalse);
  });

  test('strict vegetarian menus exclude meat, fish and eggs', () {
    for (final date in [DateTime(2026, 11, 23), DateTime(2026, 11, 26), DateTime(2026, 11, 28)]) {
      final menu = MenuPlanner.forDate(date);
      expect(menu.strictVeg, isTrue);
      for (final meal in menu.meals) {
        expect(meal.ingredients.any((x) => ['Chicken', 'Fish', 'Eggs'].contains(x)), isFalse);
      }
    }
  });

  test('every date in the year has three complete meals', () {
    for (var offset = 0; offset < 365; offset++) {
      final date = DateTime(2026, 1, 1).add(Duration(days: offset));
      final menu = MenuPlanner.forDate(date);
      expect(menu.meals.length, 3, reason: 'Date: $date');
      for (final meal in menu.meals) {
        expect(meal.en.trim(), isNotEmpty, reason: 'Date: $date');
        expect(meal.ingredients, isNotEmpty, reason: 'Meal: ${meal.en}');
        expect(meal.prep.trim(), isNotEmpty, reason: 'Meal: ${meal.en}');
      }
      if (MenuPlanner.isStrictVeg(date)) {
        for (final meal in menu.meals) {
          expect(
            meal.ingredients.any((x) => ['Chicken', 'Fish', 'Eggs'].contains(x)),
            isFalse,
            reason: 'Non-vegetarian ingredient on $date in ${meal.en}',
          );
        }
      }
    }
  });

  test('grocery estimate combines numeric quantities used in multiple meals', () {
    expect(groceryEstimate('Poha', 2), '600 g (combined for 2 meals)');
    expect(groceryEstimate('Cucumber', 3), '6 medium (combined for 3 meals)');
  });

  test('unknown grocery quantities are clearly marked as estimates', () {
    expect(groceryEstimate('Saffron', 2), contains('adjust to taste'));
  });

  const nonVegNames = ['Chicken', 'Fish', 'Eggs', 'Mutton', 'Prawns'];
  bool hasNonVeg(Meal m) => m.ingredients.any(nonVegNames.contains);
  final year = [for (var i = 0; i < 365; i++) DateTime(2026, 1, 1).add(Duration(days: i))];

  test('every vegetarian lunch and dinner is used on veg days', () {
    final lunchesUsed = <String>{}, dinnersUsed = <String>{};
    for (final date in year.where(MenuPlanner.isStrictVeg)) {
      final menu = MenuPlanner.forDate(date);
      lunchesUsed.add(menu.lunch.en);
      dinnersUsed.add(menu.dinner.en);
    }
    expect(lunchesUsed.length, vegLunches.length);
    expect(dinnersUsed.length, vegDinners.length);
  });

  test('every breakfast is served on every weekday over a year', () {
    for (var weekday = 1; weekday <= 7; weekday++) {
      final used = {for (final d in year.where((d) => d.weekday == weekday)) MenuPlanner.forDate(d).breakfast.en};
      expect(used.length, breakfasts.length, reason: 'weekday $weekday');
    }
  });

  test('no lunch repeats within any 7 consecutive days', () {
    for (var i = 0; i + 7 <= year.length; i++) {
      final week = year.sublist(i, i + 7).map((d) => MenuPlanner.forDate(d).lunch.en).toList();
      expect(week.toSet().length, week.length, reason: 'window starting ${year[i]}');
    }
  });

  test('non-vegetarian meals are occasional, never on veg days, never at both lunch and dinner', () {
    var nonVegMeals = 0;
    for (final date in year) {
      final menu = MenuPlanner.forDate(date);
      final lunchNv = hasNonVeg(menu.lunch), dinnerNv = hasNonVeg(menu.dinner);
      expect(hasNonVeg(menu.breakfast), isFalse, reason: 'Breakfast on $date');
      expect(lunchNv && dinnerNv, isFalse, reason: 'Both meals non-veg on $date');
      if (MenuPlanner.isStrictVeg(date)) expect(lunchNv || dinnerNv, isFalse, reason: 'Non-veg on veg day $date');
      nonVegMeals += (lunchNv ? 1 : 0) + (dinnerNv ? 1 : 0);
    }
    expect(nonVegMeals, lessThanOrEqualTo(120));
  });

  test('every ingredient in every meal has a grocery quantity estimate', () {
    final allMeals = [...breakfasts, ...lunches, ...dinners, ...snacks, for (final f in festivalMenus) ...f.meals];
    for (final meal in allMeals) {
      for (final item in meal.ingredients) {
        expect(groceryEstimate(item, 1), isNot(contains('small quantity')), reason: '$item in ${meal.en}');
      }
    }
  });

  test('every regular meal and snack has its own English and Marathi cooking steps', () {
    for (final meal in [...breakfasts, ...lunches, ...dinners, ...snacks]) {
      expect(recipeSteps(meal, false).first, isNot('Wash and measure all ingredients.'), reason: 'EN steps: ${meal.en}');
      expect(recipeSteps(meal, true).first, isNot(startsWith('सर्व साहित्य स्वच्छ')), reason: 'MR steps: ${meal.en}');
    }
  });

  test('every dish has its own photo file name and an emoji', () {
    final dishes = <Meal>[...breakfasts, ...lunches, ...dinners, ...snacks, for (final f in festivalMenus) ...f.meals];
    final slugs = <String, String>{};
    for (final meal in dishes) {
      final slug = mealSlug(meal);
      expect(slug, isNotEmpty, reason: meal.en);
      expect(slugs[slug] ?? meal.en, meal.en, reason: 'slug clash for $slug');
      slugs[slug] = meal.en;
      expect(mealEmoji(meal), isNotEmpty, reason: meal.en);
    }
  });

  test('there are many more recipes and mutton dishes are served', () {
    final all = {for (final m in [...breakfasts, ...lunches, ...dinners, ...snacks]) m.en};
    expect(all.length, greaterThanOrEqualTo(70));
    final mutton = <String>{};
    for (final date in year) {
      final menu = MenuPlanner.forDate(date);
      for (final meal in [menu.lunch, menu.dinner]) {
        if (meal.ingredients.contains('Mutton')) mutton.add(meal.en);
      }
    }
    expect(mutton.length, greaterThanOrEqualTo(4), reason: 'mutton dishes served over a year');
  });

  test('no vegetarian dish contains meat, fish or egg ingredients', () {
    for (final meal in [...vegLunches, ...vegDinners, ...breakfasts, ...snacks]) {
      expect(hasNonVeg(meal), isFalse, reason: meal.en);
    }
  });
  test('every ingredient and every dish has Marathi text', () {
    final dishes = <Meal>[...breakfasts, ...lunches, ...dinners, ...snacks, for (final f in festivalMenus) ...f.meals];
    for (final meal in dishes) {
      expect(prepMr.containsKey(meal.en), isTrue, reason: 'Marathi prep for ${meal.en}');
      for (final item in meal.ingredients) {
        expect(ingredientMr.containsKey(item), isTrue, reason: 'Marathi name for $item');
      }
    }
  });

  test('quantities are localised for Marathi', () {
    expect(localizeQuantity('2 tbsp'), contains('मोठा चमचा'));
    expect(localizeQuantity('small quantity; adjust to taste'), 'थोडे प्रमाण; चवीनुसार');
    expect(localizeQuantity('500 g'), '500 ग्रॅम');
    expect(ingredientName('Onion', true), 'कांदा');
    expect(ingredientName('Onion', false), 'Onion');
  });
  test('festival dishes have their own steps in both languages', () {
    for (final f in festivalMenus) {
      for (final meal in f.meals) {
        expect(festivalStepsEn.containsKey(meal.en), isTrue, reason: 'EN steps for ${meal.en}');
        expect(festivalStepsMr.containsKey(meal.en), isTrue, reason: 'MR steps for ${meal.en}');
        expect(recipeSteps(meal, false), festivalStepsEn[meal.en]);
        expect(recipeSteps(meal, true), festivalStepsMr[meal.en]);
      }
    }
  });

  test('festivals are linked to calendar dates', () {
    expect(festivalOn(DateTime(2027, 9, 4))?.en, 'Ganesh Chaturthi');
    expect(festivalOn(DateTime(2026, 12, 25))?.en, 'Christmas');
    expect(festivalOn(DateTime(2027, 6, 1)), isNull);
    final next = nextFestival(DateTime(2026, 11, 29));
    expect(next?.festival.en, 'Christmas');
    expect(next?.daysAway, 26);
    for (final f in festivalMenus) {
      expect(festivalDates.containsKey(f.en), isTrue, reason: f.en);
    }
  });
}
