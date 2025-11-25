import '../model/category_model.dart';

List<CategoryModel> getCategories() {
  List<CategoryModel> category=[];
  CategoryModel categoryModel= CategoryModel();


  categoryModel.name="Vegetables";
  categoryModel.image="images/vege.jpg";
  category.add(categoryModel);
  categoryModel= CategoryModel();

  categoryModel.name="Root Crops";
  categoryModel.image="images/root-crop.jpg";
  category.add(categoryModel);
  categoryModel= CategoryModel();

  categoryModel.name="Fruits";
  categoryModel.image="images/fruit.jpg";
  category.add(categoryModel);
  categoryModel= CategoryModel();

  categoryModel.name="Cereal Crops";
  categoryModel.image="images/pechay.jpg";
  category.add(categoryModel);
  categoryModel= CategoryModel();

  return category;
}