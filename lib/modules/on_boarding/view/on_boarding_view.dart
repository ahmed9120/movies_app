import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/core/widgets/custom_button.dart';
import 'package:movies_app/modules/on_boarding/model/on_boarding_info.dart';

import '../../../core/services/local_storage_keys.dart';
import '../../../core/services/local_storage_services.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  List<OnBoardingInfo> onBoardingInfoList = [
    OnBoardingInfo(
      title: "Find Your Next Favorite Movie Here",
      description:
          "Get access to a huge library of movies to suit all tastes. You will surely like it.",
      image: AppAssets.onBoardingImgsList[0],
      imageLayer: AppAssets.onBoardingLayersImgsList[0],
    ),
    OnBoardingInfo(
      title: "Discover Movies",
      description:
          "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
      image: AppAssets.onBoardingImgsList[1],
      imageLayer: AppAssets.onBoardingLayersImgsList[1],
    ),
    OnBoardingInfo(
      title: "Explore All Genres",
      description:
          "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
      image: AppAssets.onBoardingImgsList[2],
      imageLayer: AppAssets.onBoardingLayersImgsList[2],
    ),
    OnBoardingInfo(
      title: "Create Watchlists",
      description:
          "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
      image: AppAssets.onBoardingImgsList[3],
      imageLayer: AppAssets.onBoardingLayersImgsList[3],
    ),
    OnBoardingInfo(
      title: "Rate, Review, and Learn",
      description:
          "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
      image: AppAssets.onBoardingImgsList[4],
      imageLayer: AppAssets.onBoardingLayersImgsList[4],
    ),
    OnBoardingInfo(
      title: "Start Watching Now",
      image: AppAssets.onBoardingImgsList[5],
      imageLayer: AppAssets.onBoardingLayersImgsList[5],
    ),
  ];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var mediaQuery = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              Image.asset(
                AppAssets.onBoardingImgsList[currentIndex],
                width: mediaQuery.width,
                height: mediaQuery.height,
                fit: BoxFit.cover,
              ),
              Image.asset(
                AppAssets.onBoardingLayersImgsList[currentIndex],
                width: mediaQuery.width,
                height: mediaQuery.height,
                fit: BoxFit.cover,
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: 27,
                right: 16,
                bottom: 16,
                left: 27,
              ),
              decoration: BoxDecoration(
                color: currentIndex == 0
                    ? Colors.transparent
                    : ColorPallete.backgroundBlackColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    onBoardingInfoList[currentIndex].title,
                    textAlign: TextAlign.center,
                    style: currentIndex == 0
                        ? theme.textTheme.headlineMedium
                        : theme.textTheme.headlineSmall,
                  ),
                  if(onBoardingInfoList[currentIndex].description.isNotEmpty)
                  Text(
                    onBoardingInfoList[currentIndex].description,
                    textAlign: TextAlign.center,
                    style: currentIndex == 0
                        ? theme.textTheme.titleLarge!.copyWith(
                            color: Color(0x99FFFFFF),
                          )
                        : theme.textTheme.titleLarge,
                  ),
                  CustomButton(
                    onTap: () async{
                        if(currentIndex<5){
                          setState(() {
                            currentIndex++;
                          });
                          return;
                        }
                      await LocalStorageServices.setBool(LocalStorageKeys.onBoarding, true);
                      Navigator.pushNamed(context, PageRoutesName.login);
                    },
                    child: Text(
                      currentIndex == 0
                          ? "Explore Now"
                          : currentIndex == 5
                          ? "Finish"
                          : "Next",
                      style: theme.textTheme.headlineSmall!.copyWith(
                        color: ColorPallete.backgroundBlackColor,
                      ),
                    ),
                  ),
                  if(currentIndex!=0)
                    CustomButton(
                      onTap: () {setState(() {
                        if(currentIndex>0) currentIndex--;
                      });},
                      buttonColor: Colors.transparent,
                      child: Text(
                            "Back",
                        style: theme.textTheme.headlineSmall!.copyWith(
                          color: ColorPallete.yellowColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
