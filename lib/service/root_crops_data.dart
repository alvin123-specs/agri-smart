import '../model/roots_crop_model.dart';

List<RootCropsModel> getRootCrops() {
  List<RootCropsModel> rootcrops=[];
  RootCropsModel rootcropsModel= RootCropsModel();

  rootcropsModel.name="Kamote";
  rootcropsModel.image="images/root1.jpg";
  rootcropsModel.price="60.00 per kilo";
  rootcropsModel.description = "Kamote";
  rootcropsModel.isWeightBased = true;
  rootcropsModel.pricePerKilo = 60.00;
  rootcrops.add(rootcropsModel);
  rootcropsModel= RootCropsModel();

  rootcropsModel.name="Cassava";
  rootcropsModel.image="images/root2.jpg";
  rootcropsModel.price="40.00 per kilo";
  rootcropsModel.description = "Fresh Cassava";
  rootcropsModel.isWeightBased = true;
  rootcropsModel.pricePerKilo = 40.00;
  rootcrops.add(rootcropsModel);
  rootcropsModel= RootCropsModel();

  rootcropsModel.name="Taro";
  rootcropsModel.image="images/root3.png";
  rootcropsModel.price="70.00 per kilo";
  rootcropsModel.description= "Taro";
  rootcropsModel.isWeightBased = true;
  rootcropsModel.pricePerKilo = 70.00;
  rootcrops.add(rootcropsModel);
  rootcropsModel= RootCropsModel();

  rootcropsModel.name="Singkamas";
  rootcropsModel.image="images/root4.jpg";
  rootcropsModel.price="50.00 per kilo";
  rootcropsModel.description="Singkamas";
  rootcropsModel.isWeightBased = true;
  rootcropsModel.pricePerKilo = 50.00;
  rootcrops.add(rootcropsModel);
  rootcropsModel= RootCropsModel();

  return rootcrops;
}