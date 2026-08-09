import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/buttonstyle.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/widget/cat_badge.dart';
import 'package:flutter_application_1/widget/custom_appbar.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';
import 'package:flutter_svg/svg.dart';

class ProductSingleScreen extends StatelessWidget {
  const ProductSingleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          child: Row(
            spacing: AppDimmense.medium,
            children: [
              Cartbadge(),
              Expanded(
                child: Text(
                  "ساعت شیائومی mi Watch lite",
                  textDirection: TextDirection.rtl,
                ),
              ),
              SvgPicture.asset(Assets.svg.close),
            ],
          ),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(
                    Assets.png.unnamed.path,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    padding: EdgeInsets.all(AppDimmense.medium),
                    margin: EdgeInsets.all(AppDimmense.medium),
                    color: Colors.white,
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("بنسر", style: LightApptextStyle.producttitle),
                        Text(
                          "مسواک بنسر مدل اکسترا با برس متوسط 3 عددی",
                          style: LightApptextStyle.producttitle,
                        ),
                        AppDimmense.large.height,
                        Divider(),
                        ProductTabview(),
                        60.0.height,
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                width: double.infinity,
                height: 60,
                color: AppColors.btmNavColor,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(" ${23000.seperateWithComma}تومان "),

                            Container(
                              height: 30,
                              width: 40,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  AppDimmense.large,
                                ),

                                color: AppColors.redcolor,
                              ),
                              child: Center(
                                child: Text(
                                  "20%",
                                  style: LightApptextStyle.discounttextstyle,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Text(
                          23800.seperateWithComma,
                          style: LightApptextStyle.oldprice,
                        ),
                      ],
                    ),

                    ElevatedButton(
                      onPressed: () {},
                      style: Appbuttonstyle.appbuttonStyle,
                      child: Text(AppStrings.addToBasket),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductTabview extends StatefulWidget {
  const ProductTabview({super.key});

  @override
  State<ProductTabview> createState() => _ProductTabviewState();
}

int selectedtabindex = 0;

class _ProductTabviewState extends State<ProductTabview> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 50,
          width: double.infinity,
          child: ListView.builder(
            reverse: true,
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            itemExtent: MediaQuery.sizeOf(context).width / tabs.length,
            itemBuilder: (context, index) {
              return SizedBox(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedtabindex = index;
                    });
                  },
                  child: Text(
                    tabs[index],
                    style: selectedtabindex == index
                        ? LightApptextStyle.seletedtabs
                        : LightApptextStyle.unseletedtabs,
                  ),
                ),
              );
            },
          ),
        ),
        IndexedStack(
          index: selectedtabindex,
          children: [future(), review(), comment()],
        ),
      ],
    );
  }
}

List<String> tabs = ["خصوصیتن", "نقدبرسی", "نظرات"];

class future extends StatelessWidget {
  const future({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      """واشنگتن — مقام‌های آمریکایی می‌گویند دونالد ترامپ، رئیس‌جمهور آمریکا، طی هفته‌ها در حال آماده‌کردن زمینه برای اعلام پیروزی در جنگ ایران بود؛ مشروط بر اینکه تهران تنگه هرمز را به‌طور کامل بازگشایی کند. او حتی در گفت‌وگوهای خصوصی با دستیاران ارشد خود این احتمال را مطرح کرده بود که حاضر است بدون دستیابی به توافق هسته‌ای از جنگ خارج شود.

اما دستیابی به همین هدف محدودتر نیز دشوارتر شد؛ زیرا ایران روز شنبه بالاترین بهایی را که تاکنون برای اجازه دادن به جریان آزاد تردد در این آبراه مطالبه کرده، مطرح کرد: دریافت میلیاردها دلار از آمریکا، خروج نیروهای آمریکایی از منطقه، پایان محاصره دریایی آمریکا و امتیازات دیگری از این دست.

این زنجیره سریع تحولات نشان می‌دهد گزینه‌های ترامپ برای خروج از درگیری بار دیگر محدودتر شده است. ترامپ بارها تهدید کرده کارزار بمباران را به‌شدت گسترش خواهد داد و سپس از این تصمیم عقب‌نشینی کرده است. اما آشفتگی اخیر در مذاکرات نشان می‌دهد تهران خود را برای یک درگیری طولانی و فرسایشی آماده کرده است.

مونا یعقوبیان، مدیر برنامه خاورمیانه در مرکز مطالعات راهبردی و بین‌المللی در واشنگتن، گفت:

«مطالبات سخت‌گیرانه اخیر ایران برای بازگشایی تنگه، برای رئیس‌جمهور به‌طور فزاینده‌ای دشوار می‌کند که راه خروجی آبرومندانه از این درگیری بسازد.»

گرگوری برو، کارشناس ایران در شرکت مشاوره‌ای اوراسیا گروپ، نیز گفت:

«ایرانی‌ها کاملاً معتقدند که ترامپ می‌خواهد از جنگ خارج شود و تمرکزش بر باز کردن تنگه است؛ به همین دلیل سخت بازی می‌کنند.»

از ماه آوریل تاکنون، اولتیماتوم کاخ سفید مبنی بر اینکه ایران هرگز نباید به سلاح هسته‌ای دست یابد، بر مذاکرات دیپلماتیک سایه انداخته است. ترامپ تلاش داشت مذاکرات هسته‌ای را در قالب مذاکرات گسترده‌تر با ایران بگنجاند، اما این مذاکرات بیش از حد دشوار از آب درآمده و در نتیجه کاخ سفید در هفته‌های اخیر تمرکز بیشتری بر بازگشایی تنگه هرمز گذاشته است.

توانایی ایران برای عملاً مختل کردن این آبراه از طریق حملات پراکنده موشکی و پهپادی، اهرم فشار قدرتمندی برای این کشور ایجاد کرده است؛ تردد تجاری را مختل و بازار جهانی نفت را متلاطم کرده است. ترامپ طی هفته‌های اخیر بارها اعلام کرده تنگه هرمز کاملاً باز شده، اما هر بار این اعلام‌ها زودهنگام از آب درآمده است.

اکنون که کمتر از سه ماه تا انتخابات میان‌دوره‌ای باقی مانده و قیمت بنزین همچنان بسیار بالاتر از زمان پیش از آغاز جنگ در اواخر فوریه است، ترامپ به دنبال راهی است تا به مردم آمریکا بگوید جنگ به پیروزی رسیده است.
""", textAlign:TextAlign.right

    );
  }
}

class review extends StatelessWidget {
  const review({super.key});

  @override
  Widget build(BuildContext context) {
    return Text("برسی");
  }
}

class comment extends StatelessWidget {
  const comment({super.key});

  @override
  Widget build(BuildContext context) {
    return Text("نظرات");
  }
}
