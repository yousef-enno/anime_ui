import 'package:anmie_ui/core/helper/app_const.dart';
import 'package:anmie_ui/core/helper/app_styles.dart';
import 'package:anmie_ui/core/helper/container_decoration.dart';
import 'package:anmie_ui/features/home_view/view/widget/categories_section.dart';
import 'package:anmie_ui/features/home_view/view/widget/custom_nav_bar.dart';
import 'package:anmie_ui/features/home_view/view/widget/poster_widget.dart';
import 'package:anmie_ui/features/home_view/view/widget/top_charcters_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
       
        },
        icon: const Icon(Icons.workspace_premium_outlined),
        label: const Text('Upgrade'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: Container(
        decoration: ContainerDecorations.backgroundGradient,
        child: Stack(
          children: [
            Positioned(
              top: -130.h,
              right: -180.w,
              child: Image.asset(
                'assets/images/Star1.png',
                width: 430.w,
                fit: BoxFit.cover,
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h),
                    Text(
                      'Where Anime Comes Alive',
                      style: AppStyles.heaLineText,
                    ),
                    SizedBox(height: 24.h),
                    CategoriesSection(categories: AppConstants.categories),
                    SizedBox(height: 24.h),
                    PosterWidget(),
                    SizedBox(height: 24.h),
                    Text('Top Characters', style: AppStyles.heaLineText),
                    SizedBox(height: 24.h),
                    SizedBox(height: 200.h, child: TopCharactersWidget()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomNavBar(),
    );
  }
}
