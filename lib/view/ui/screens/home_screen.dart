import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:zekr/core/helpers/extensions.dart';
import 'package:zekr/core/routing/routes.dart';
import 'package:zekr/core/themes/app_colors.dart';
import 'package:zekr/core/themes/app_text.dart';
import 'package:zekr/view/ui/widgets/stream_clock_widget.dart';
import 'package:zekr/view_model/categories_cubit/categories_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 30.0, left: 20.0, right: 20.0),
        child: Stack(
          children: [
            Positioned(
              right: 5.w,
              top: 75.h,

              child: SvgPicture.asset(
                colorFilter: ColorFilter.mode(
                  Colors.grey.shade200,
                  BlendMode.srcIn,
                ),
                'assets/svgs/mosque.svg',
                height: 100,
              ),
            ),

            Column(
              children: [
                ListTile(
                  title: Text(
                    'السلام عليكم و رحمة الله و بركاته',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 8, 68, 50),
                      fontFamily: "Cairo",
                    ),
                    textAlign: TextAlign.start,
                  ),
                  subtitle: Text(
                    'بارك الله في يومك',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey,
                      fontFamily: "Cairo",
                    ),
                  ),
                    trailing: CircleAvatar(backgroundColor: AppColors.secondaryGreen,
                    radius: 20.r,
                      child: Icon(Icons.mosque_rounded, color: Colors.amber, size: 25.sp)),
                ),
                Row(
                  children: [
                    SizedBox(height: 90.h),
                    Icon(Icons.watch_later_outlined, color: Colors.yellow),
                    SizedBox(width: 10.w),
                    const StreamClockWidget(),
                  ],
                ),

                Container(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 10,
                    bottom: 10,
                  ),
                  width: double.infinity,
                  height: 170.h,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0A5A42), Color(0xFF084432)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/svgs/rub-el-hizb.svg',
                            height: 17.h,
                            colorFilter: ColorFilter.mode(
                              Colors.yellowAccent,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            'ذكر اليوم',
                            style: AppText.cairo15Bold.copyWith(
                              color: Colors.yellowAccent,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'سبحان الله',
                        style: TextStyle(color: Colors.white, fontSize: 24.sp, fontFamily: "Cairo"),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'الأذكار',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondaryGreen,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(Routes.categories);
                      },
                      child: Row(
                        children: [
                          Text(
                            'عرض الكل',
                            style: AppText.cairo15Bold.copyWith(
                              color: Colors.amber,
                              fontSize: 12.sp
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.amber,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 10),
                BlocProvider(
                  create: (context) => CategoriesCubit()..getCategories(),
                  child: BlocBuilder<CategoriesCubit, CategoriesState>(
                    builder: (context, state) {
                      if (state is CategoriesSuccess) {
                        /// Get the first 4 categories from the list of categories
                        final frist4Categories = state.categories
                            .take(4)
                            .toList();
                        return Expanded(
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio:11 / 7,
                                ),
                            itemCount: frist4Categories.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  context.pushNamed(
                                    Routes.details,
                                    arguments: {
                                      "id": frist4Categories[index].id,
                                      "title": frist4Categories[index].title,
                                    },
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color.fromARGB(255, 196, 196, 197),
                                        spreadRadius: 2.r,
                                        blurRadius: 5.r,
                                        offset: Offset(
                                          0,
                                          5.r,
                                        ), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        radius: 30.r,
                                        backgroundColor:Color.fromARGB(255, 221, 237, 227) ,
                                        child: SvgPicture.asset(
                                          frist4Categories[index].icon,
                                          height: 40,
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      SizedBox(
                                        width: 50.w,
                                        child:Text(
                                          frist4Categories[index].title,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Cairo",
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.secondaryGreen,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        color: AppColors.secondaryGreen,
                                        size: 15,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }
                      return const Center(
                        child: Text(
                          'Categories List Here',
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondaryGreen,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
