import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:minimart/core/theme/app_colors.dart';
import 'package:minimart/features/onBoard/screens/home_screen.dart';
class SplashScreen extends HookConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {

    useEffect((){
      Future.delayed(const Duration(seconds: 2),(){
        if(!context.mounted) return;

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));

      });

      return null;
    },[]);

    return Scaffold(
     // backgroundColor: ,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Mini Mart",style: TextStyle(color:AppColors.primary ),),
            Icon(Icons.shopping_bag_rounded,color: AppColors.primary,
            size: 80,
            ),
          ],
        ),

        ),

    );
  }
}
