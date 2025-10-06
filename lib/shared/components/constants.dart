//baseUrl : https://newsapi.org/
//method(url) :  v2/top-headlines?
//qeury : country=us&category=business&apiKey=2656f315363547c1910a77e22361ec07

import 'package:shop_app/modules/shop_app/login/shop_login_screen.dart';
import 'package:shop_app/shared/components/components.dart';
import 'package:shop_app/shared/network/local/cache_helper.dart';

void signOut(context){
  CacheHelper.removeData(
    key: 'token',
  ).then((value){
    if(value){
      navigateAndFinish(context, ShopLoginScreen());
    }
  });
}

// prints
void printFullText(String text){
  final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
  pattern.allMatches(text).forEach((match) => print(match.group(0)));
}

String token = '';

String uId = '';