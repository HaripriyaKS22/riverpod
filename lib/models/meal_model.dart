class meal{
  final String idMeal;
   final String strMeal;
  final String? strMealAlternate;
  final String strCategory;
  final String strArea;

  meal({
    required this.idMeal,
    required this.strMeal,
    this.strMealAlternate,
    required this.strCategory,
    required this.strArea,
  });

  factory meal.fromjson(Map<String,dynamic>mealjson){
    return meal(
      idMeal: mealjson['idMeal'],
      strMeal: mealjson['strMeal'],
      strMealAlternate: mealjson['strMealAlternate'],
      strCategory: mealjson['strCategory'],
      strArea: mealjson['strArea'],
    );
  }
}