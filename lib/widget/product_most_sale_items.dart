import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

class ProductMostSaleItems extends StatelessWidget {
  const ProductMostSaleItems({
    super.key,
    required this.productname,
    required this.price,
    this.oldprice = 0,
    this.discount = 0,
    this.time = 0,
  });
  final productname;
  final price;
  final oldprice;
  final discount;
  final time;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppDimmense.medium),
      padding: EdgeInsets.all(AppDimmense.medium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppDimmense.medium)),
        gradient: LinearGradient(
          colors: AppColors.productBgGradiant,
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
        ),
      ),
      width: 200,
      child: Column(
        children: [
          Image.asset(Assets.png.unnamed.path),
          Align(
            alignment: AlignmentGeometry.centerRight,
            child: Text(productname, style: LightApptextStyle.producttitle),
          ),
          AppDimmense.medium.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${20000.seperateWithComma} تومان  ",
                    style: LightApptextStyle.titletextstyle,
                  ),
                  Visibility(
                    visible:oldprice>0?true:false ,
                    child: Text(
                      125000.seperateWithComma,
                      style: LightApptextStyle.oldprice,
                    ),
                  ),
                ],
              ),

              Visibility(
                visible: discount>0?true:false,
                child: Container(
                  padding: EdgeInsets.all(AppDimmense.small * .5),
                  decoration: BoxDecoration(
                    color: AppColors.redcolor,
                
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimmense.medium),
                    ),
                  ),
                  child: Text(
                    "5%",
                    style: LightApptextStyle.discounttextstyle,
                  ),
                ),
              ),
            ],
          ),
          AppDimmense.medium.height,
          Visibility(
            visible:time>0?true:false ,
            child: Container(
              width: double.infinity,
              height: 2.5,
              color: Colors.blue,
              margin: EdgeInsets.all(AppDimmense.small),
            ),
          ),

          Visibility(
            visible: time>0?true:false,
            child: Text("2:58:33", style: LightApptextStyle.timer)),
        ],
      ),
    );
  }
}
