class HomeModel{
  late bool status;
  late HomeDataModel data;

  HomeModel.fromJson(Map<String, dynamic> json){
    status = json['status'];
    data = HomeDataModel.fromJson(json['data']);
  }
}
class HomeDataModel{

  List<BannerModel> banners = [];
  List<ProductModel> products = [];


  HomeDataModel.fromJson(Map<String, dynamic> json){

    if (json['banners'] != null) { // ✅ Corrected key and added null check
      json['banners'].forEach((element) {
        banners.add(BannerModel.fromJson(element)); // ✅ Parse as BannerModel
      });
    }

    if (json['products'] != null) {
      json['products'].forEach((element) {
        products.add(ProductModel.fromJson(element)); // ✅ Parse as ProductModel
      });
    }
  }
}

class BannerModel{

  late int id;
  late String image;

  BannerModel.fromJson(Map<String, dynamic> json){
    id = json['id'];
    image = json['image'];
  }

}


class ProductModel{

  late int id;
  late dynamic price;
  late dynamic oldPrice;
  late dynamic discount;
  late String image;
  late String name;
  late bool inFavorites;
  late bool inCart;

  ProductModel.fromJson(Map<String, dynamic> json){
    id = json['id'];
    price = json['price'];
    oldPrice = json['oldPrice'];
    discount = json['discount'];
    image = json['image'];
    name = json['name'];
    inFavorites = json['inFavorites'];
    inCart = json['inCart'];
  }
}