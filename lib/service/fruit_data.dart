import '../model/fruit.model.dart';

List<FruitModel> getFruit() {
  List<FruitModel> fruits = [];
  FruitModel fruitModel = FruitModel();

  // Banana
  fruitModel.name = "Banana";
  fruitModel.image = "images/fruit1.jpg";
  fruitModel.price = "65.00 per kilo";
  fruitModel.description = "Banana";
  fruitModel.isWeightBased = true;
  fruitModel.pricePerKilo = 65.00;
  fruits.add(fruitModel);

  fruitModel = FruitModel();

  // Mango
  fruitModel.name = "Mango";
  fruitModel.image = "images/fruit2.png";
  fruitModel.price = "80.00 per kilo";
  fruitModel.description = "Fresh Mango";
  fruitModel.isWeightBased = true;
  fruitModel.pricePerKilo = 80.00;
  fruits.add(fruitModel);

  fruitModel = FruitModel();

  // Pineapple 1 (This was missing!)
  fruitModel.name = "Pineapple";
  fruitModel.image = "images/fruit3.jpg";
  fruitModel.price = "55.00 per kilo";
  fruitModel.description = "Pineapple";
  fruitModel.isWeightBased = true;
  fruitModel.pricePerKilo = 55.00;
  fruits.add(fruitModel);

  fruitModel = FruitModel();

  // Papaya
  fruitModel.name = "Papaya";
  fruitModel.image = "images/fruit4.jpg";
  fruitModel.price = "30.00 per kilo";
  fruitModel.description = "Papaya";
  fruitModel.isWeightBased = true;
  fruitModel.pricePerKilo = 30.00;
  fruits.add(fruitModel);

  fruitModel = FruitModel();

  // Pineapple 2
  fruitModel.name = "Pineapple";
  fruitModel.image = "images/fruit5.png";
  fruitModel.price = "50.00 per kilo";
  fruitModel.description = "Pineapple";
  fruitModel.isWeightBased = true;
  fruitModel.pricePerKilo = 50.00;
  fruits.add(fruitModel);

  return fruits;
}