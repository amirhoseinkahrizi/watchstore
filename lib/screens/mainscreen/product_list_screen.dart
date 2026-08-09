import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/widget/cat_badge.dart';
import 'package:flutter_application_1/widget/custom_appbar.dart';
import 'package:flutter_application_1/widget/product_items.dart';
import 'package:flutter_svg/svg.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ////  SvgPicture.asset(Assets.svg.cart),
              Cartbadge(count: 8),
              Row(
                spacing: 18,
                children: [
                  Text("پرفروش ترین ها"),
                  SvgPicture.asset(Assets.svg.sort),
                ],
              ),
              SvgPicture.asset(Assets.svg.close),
            ],
          ),
        ),
        body: Column(
          children: [AppDimmense.large.height, TagList(), productlistitem()],
        ),
      ),
    );
  }
}



class TagList extends StatelessWidget {
  const TagList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(AppDimmense.medium),
            width: 65,
            margin: EdgeInsets.symmetric(horizontal: AppDimmense.medium),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(AppDimmense.large),
            ),
            child: Center(
              child: Text("کسشعر", style: LightApptextStyle.taglist),
            ),
          );
        },
      ),
    );
  }
}

class productlistitem extends StatelessWidget {
  const productlistitem({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.5
         ),

        itemCount: 8,
        itemBuilder: (context, index) {
          return ProductItems(productname: "ساعت شائمی", price: 25000);
        },
      ),
    );
  }
}
