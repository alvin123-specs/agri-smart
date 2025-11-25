class VegetableModel {
  String? name;
  String? image;
  String? price;
  String? description;
  bool isWeightBased;
  double pricePerKilo;

  VegetableModel({
    this.name,
    this.image,
    this.price,
    this.description,
    this.isWeightBased = true,
    this.pricePerKilo = 0.0,
  });
}