import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../provider/api_provider.dart';


class CarousalImageWidget extends StatefulWidget {
  const CarousalImageWidget({super.key});

  @override
  State<CarousalImageWidget> createState() => _CarousalImageWidgetState();
}

class _CarousalImageWidgetState extends State<CarousalImageWidget> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ApiProvider>(context, listen: false).getCarousalImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApiProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF0097A7),
              strokeWidth: 3.0,
            ),
          );
        }

        final images = provider.carousalModel?.slides ?? [];

        if (images.isEmpty) {
          return const Center(child: Text("No images available"));
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: SizedBox(
            height: 220,
            child: CarouselSlider(
              options: CarouselOptions(
                height: 220,
                autoPlay: true,
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                viewportFraction: 1.0, // Full width
              ),
              items: images.map((slide) {
                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      "https://admire.net.in/${slide.sliderImage}",
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover, // or BoxFit.fill depending on image aspect
                      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
