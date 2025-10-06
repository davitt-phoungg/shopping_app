class FavoritesModel{
  late bool status;
  late String message;
  Data? data;

  FavoritesModel.fromJson(Map<String, dynamic> json){
    status = json['status'];
    message = json['message'];
    data = json['data']!= null? Data.fromJson(json['data']) : null;
  }
}

class Data {
  late int currentPage;
  late List<FavoritesData> data;
  late String firstPageUrl;
  late int from;
  late int lastPage;
  late String? lastPageUrl;
  late String? nextPageUrl;
  late String path;
  late int perPage;
  late String? prevPageUrl;
  late int to;
  late int total;

  Data.fromJson(Map<String, dynamic> json){
    currentPage = json['currentPage'];
    data = []; // ✅ Correct list initialization
    if (json['data'] != null) {
      json['data'].forEach((v) {
        data.add(FavoritesData.fromJson(v)); // ✅ Correct type
      });
    }
    firstPageUrl = json['firstPageUrl'];
    from = json['from'];
    lastPage = json['lastPage'];
    lastPageUrl = json['lastPageUrl'];
    nextPageUrl = json['nextPageUrl'];
    path = json['path'];
    perPage = json['perPage'];
    prevPageUrl = json['prevPageUrl'];
    to = json['to'];
    total = json['total'];
  }
}

class FavoritesData {
  late int id;
  Product? product;

  FavoritesData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    product = json['product']!= null? Product.fromJson(json['product']) : null;

  }
}

class Product {
  late int id;
  late dynamic price;
  late dynamic oldPrice;
  late String name;
  late String image;
  late dynamic discount;
  late String description;

  Product({
    required this.id,
    required this.price,
    required this.oldPrice,
    required this.name,
    required this.image,
    required this.discount,
    required this.description,
  });

  Product.fromJson(Map<String, dynamic> json){
    id = json['id'];
    price = json['price'];
    oldPrice = json['old_price'];
    name = json['name'];
    image = json['image'];
    discount = json['discount'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['price'] = price;
    data['old_price'] = oldPrice;
    data['name'] = name;
    data['image'] = image;
    data['discount'] = discount;
    data['description'] = description;
    return data;
  }
}