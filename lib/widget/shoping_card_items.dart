
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/widget/surface_container.dart';
import 'package:flutter_svg/svg.dart';

class ShopingCartItems extends StatelessWidget {
    ShopingCartItems({
    super.key,
    required this.producttitle,
        required this.price,
            required this.oldPrice,
                required this.count,
                
 
  });
    String producttitle;
   final int price;
   final int oldPrice;
   final  int count;
  
  @override
  Widget build(BuildContext context) {
    return Surfacecontainer(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                 producttitle,
                  style: LightApptextStyle.producttitle,
                ),
                Text(
                  "قیمت:${oldPrice.seperateWithComma} تومان",
                  style: LightApptextStyle.titletextstyle
                      .copyWith(color: Colors.grey),
                ),
                Text(
                  "باتخفیف:${price.seperateWithComma} تومان",
                  style: LightApptextStyle.producttitle.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
                Divider(),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(Assets.svg.delete),
                    ),
                    Expanded(child: SizedBox.shrink()),
    
                    IconButton(
                      onPressed: (){},
                      icon: SvgPicture.asset(Assets.svg.minus),
                    ),
                    Text("$count تعداد"),
                    IconButton(
                      onPressed: (){},
                      icon: SvgPicture.asset(Assets.svg.plus),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Image.asset(Assets.png.unnamed.path),
        ],
      ),
    );
  }
}
