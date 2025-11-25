

import '../model/vegetable_model.dart';

List<VegetableModel> getVegetable() {
  List<VegetableModel> vegetable = [];
  VegetableModel vegetableModel = VegetableModel();


  vegetableModel.name = "Cucumber";
  vegetableModel.image = "images/vege5.jpg";
  vegetableModel.price = "30.00 per kilo";
  vegetableModel.description = "Fresh green cucumbers";
  vegetableModel.isWeightBased = true;
  vegetableModel.pricePerKilo = 30.00;
  vegetable.add(vegetableModel);
  vegetableModel= VegetableModel();



  vegetableModel.name = "Cabbage";
  vegetableModel.image = "images/vege1.png";
  vegetableModel.price = "25.00 per kilo";
  vegetableModel.description = "Fresh green cabbage";
  vegetableModel.isWeightBased = true;
  vegetableModel.pricePerKilo = 25.00;
  vegetable.add(vegetableModel);
  vegetableModel= VegetableModel();

  vegetableModel.name = "Kangkong";
  vegetableModel.image = "images/vege2.png";
  vegetableModel.price = "20.00 per kilo";
  vegetableModel.description = "Fresh green kangkong";
  vegetableModel.isWeightBased = true;
  vegetableModel.pricePerKilo = 20.00;
  vegetable.add(vegetableModel);
  vegetableModel= VegetableModel();

  vegetableModel.name = "Squash";
  vegetableModel.image = "images/vege3.jpg";
  vegetableModel.price = "40.00 per kilo";
  vegetableModel.description = "Fresh Squash";
  vegetableModel.isWeightBased = true;
  vegetableModel.pricePerKilo = 40.00;
  vegetable.add(vegetableModel);
  vegetableModel= VegetableModel();

  vegetableModel.name = "String Beans";
  vegetableModel.image = "images/vege4.jpg";
  vegetableModel.price = "35.00 per kilo";
  vegetableModel.description = "Fresh String Beans";
  vegetableModel.isWeightBased = true;
  vegetableModel.pricePerKilo = 35.00;
  vegetable.add(vegetableModel);
  vegetableModel= VegetableModel();

  return vegetable;
}