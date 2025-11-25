import '../model/cerearl_crops_model.dart';

List<CerealCropsModel> getCerealCrops() {
  List<CerealCropsModel> cerealcrops = [];
  CerealCropsModel cerealcropsModel = CerealCropsModel();

  // Rice 1
  cerealcropsModel.name = "Rice";
  cerealcropsModel.image = "images/cerealcrop1.jpg";
  cerealcropsModel.price = "40.00 per kilo";
  cerealcropsModel.description = "Premium quality rice";
  cerealcropsModel.isWeightBased = true;
  cerealcropsModel.pricePerKilo = 40.00;
  cerealcrops.add(cerealcropsModel);
  cerealcropsModel = CerealCropsModel();

  // Corn - Mais
  cerealcropsModel.name = "Corn - Mais";
  cerealcropsModel.image = "images/cerealcrop2.jpg";
  cerealcropsModel.price = "50.00 per kilo";
  cerealcropsModel.description = "Fresh corn"; // Added description
  cerealcropsModel.isWeightBased = true;
  cerealcropsModel.pricePerKilo = 50.00;
  cerealcrops.add(cerealcropsModel);
  cerealcropsModel = CerealCropsModel();

  // Rice 2
  cerealcropsModel.name = "Rice";
  cerealcropsModel.image = "images/cerealcrop3.jpg";
  cerealcropsModel.price = "38.00 per kilo";
  cerealcropsModel.description = "Regular rice"; // Added description
  cerealcropsModel.isWeightBased = true;
  cerealcropsModel.pricePerKilo = 38.00;
  cerealcrops.add(cerealcropsModel);
  cerealcropsModel = CerealCropsModel();

  // Jasmin Rice
  cerealcropsModel.name = "Jasmin Rice";
  cerealcropsModel.image = "images/cerealcrop4.jpg";
  cerealcropsModel.price = "30.00 per kilo";
  cerealcropsModel.description = "Fragrant jasmine rice"; // Added description
  cerealcropsModel.isWeightBased = true;
  cerealcropsModel.pricePerKilo = 30.00;
  cerealcrops.add(cerealcropsModel);
  cerealcropsModel = CerealCropsModel();

  // Sweet Corn
  cerealcropsModel.name = "Sweet Corn";
  cerealcropsModel.image = "images/cerealcrop5.jpg";
  cerealcropsModel.price = "60.00 per kilo";
  cerealcropsModel.description = "Sweet corn"; // Added description
  cerealcropsModel.isWeightBased = true;
  cerealcropsModel.pricePerKilo = 60.00;
  cerealcrops.add(cerealcropsModel);

  return cerealcrops;
}