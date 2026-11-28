import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/buttonstyle.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/widget/custom_appbar.dart';
import 'package:flutter_application_1/widget/shoping_card_items.dart';

class BasketScreen extends StatelessWidget {
  const BasketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          child: Align(
            alignment: AlignmentGeometry.centerRight,
            child: Text("سبد خرید"),
          ),
        ),

        body: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: AppDimmense.medium),
              padding: EdgeInsets.all(AppDimmense.medium),
              height: size.height * .1,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(1, 3),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.arrow_back_ios_new_rounded),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          AppStrings.sendToAddress,
                          style: LightApptextStyle.hinttextstyle,
                        ),
                        FittedBox(
                          child: Text(
                            AppStrings.lurem,
                            style: LightApptextStyle.producttitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ShopingCartItems(
                    producttitle: "ساعت کسشعر",
                    price: 2000000,
                    oldPrice: 450000,
                    count: 26,
                  );
                },
              ),
            ),

            SizedBox(
              height: 50,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "${37800.seperateWithComma} تومان",
                    style: LightApptextStyle.titletextstyle,
                    textDirection: TextDirection.rtl,
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: Appbuttonstyle.appbuttonStyle.copyWith(
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.redcolor,
                      ),
                    ),
                    child: Text(AppStrings.continueToPurchase),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
