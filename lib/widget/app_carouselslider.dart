import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

final List<String> imglist = [
  'https://www.panerai.com/content/dam/rcq/pan/iT/oH/g5/Q8/ik/-y/az/I6/5W/pA/qQ/iToHg5Q8ik-yazI65WpAqQ.png.transform.global_square_image_360_2x.png',
  'https://file.batobox.com/media/storage/B0FF3NV8GQ-image-0.jpg',
  'https://static.watchonline.shop/public/products/216414/gallery/176936/mg43ph6i-1.jpg',
  'https://static.watchonline.shop/public/products/214165/gallery/165741/ml42p66i-1.jpg',
];
int _current = 0;
CarouselSliderController _carouselSliderController = CarouselSliderController();

class AppCarouselSlider extends StatefulWidget {
  const AppCarouselSlider({super.key});

  @override
  State<AppCarouselSlider> createState() => _AppCarouselSliderState();
}

class _AppCarouselSliderState extends State<AppCarouselSlider> {
  List<Widget> items = imglist
      .map(
        (e) => CachedNetworkImage(
          imageUrl: e.toString() ,
          errorWidget: (context, url, error) => Icon(Icons.error_outline),
          placeholder: (context, url) => CircularProgressIndicator(strokeAlign: 8,),
          imageBuilder: (context, imageProvider) => ClipRRect( borderRadius:BorderRadius.all(Radius.circular(AppDimmense.medium))  ,child: Image.network(e)),
        ),
      )
      .toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.all(AppDimmense.medium),
          padding: EdgeInsets.all(AppDimmense.medium),

          child: CarouselSlider(
            carouselController: _carouselSliderController,
            items: items,
            options: CarouselOptions(
              animateToClosest: true,
              autoPlay: true,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: imglist
              .asMap()
              .entries
              .map(
                (e) => GestureDetector(
                  onTap: () => _carouselSliderController.jumpToPage(e.key),
                  child: Container(
                    margin: EdgeInsets.all(AppDimmense.medium),
                    padding: EdgeInsets.all(AppDimmense.medium),
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: _current == e.key ? Colors.black : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
