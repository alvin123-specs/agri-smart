class CerealCropsModel {
  String? name;
  String? image;
  String? price;
  String? description;
  bool isWeightBased;
  double pricePerKilo;

  CerealCropsModel({
    this.name,
    this.image,
    this.price,
    this.description,
    this.isWeightBased = true,
    this.pricePerKilo = 0.0,
  });
}