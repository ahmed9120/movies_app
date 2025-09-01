import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/services/local_storage_keys.dart';

import '../../core/services/local_storage_services.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }
_navigate()async{
  await Future.delayed(const Duration(seconds: 2));
  final bool alreadyShowedOnBoarding= LocalStorageServices.getBool(LocalStorageKeys.onBoarding)??false;
  if(alreadyShowedOnBoarding){
    Navigator.pushNamed(context, PageRoutesName.login);
  }else{
    Navigator.pushNamed(context, PageRoutesName.onBoarding);
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(AppAssets.logoIcn, height: 118,width: 121,),
      ),
    );
  }
}
