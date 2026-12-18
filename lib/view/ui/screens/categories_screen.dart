import 'package:flutter/material.dart';
// import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:zekr/core/helpers/extensions.dart';
import 'package:zekr/core/routing/routes.dart';
import 'package:zekr/core/themes/app_text.dart';
import 'package:zekr/view_model/categories_cubit/categories_cubit.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoriesCubit()..getCategories(),
      child: Scaffold(
        appBar: AppBar(
            backgroundColor:Colors.white,
          leading: IconButton(
            onPressed: context.pop,
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          ),
          title: Text(
            'الأذكار',
            style: AppText.cairo25BoldGreen,
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<CategoriesCubit, CategoriesState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state is CategoriesFailed) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Center(child: Text('Error: ${state.errorMessage}')),
                  actions: [
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text('Ok'),
                    ),
                  ],
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CategoriesSuccess) {
              return ListView.builder(
                itemCount: state.categories.length,
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () {
                    context.pushNamed(
                      Routes.details,
                      arguments: {
                        'id': state.categories[index].id,
                        'title': state.categories[index].title,
                      }
                    );
                  },
                  child: Container(

                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(255, 196, 196, 197),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 5), // changes position of shadow
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    width: double.infinity,
                    height: 90,
                    margin: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[ 
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color.fromARGB(255, 221, 237, 227) ,
                          child: SvgPicture.asset(
                            colorFilter: ColorFilter.mode(
                              Color(0xFF0A4736),
                              BlendMode.srcIn,
                            ),
                            state.categories[index].icon,
                            width: 40,
                            height: 40,
                          ),
                        ),
                        
                         Text(
                          state.categories[index].title,
                          style: AppText.cairo15Bold.copyWith(
                            color: Color(0xFF0A4736),
                            fontSize: 17.sp
                          ),
                        ),
                      
                          Icon(Icons.arrow_forward_ios),
                      
                      ]
                    ),
                  ),
                ),
              );
            }
            return Center(child: Text('No categories available'));
          },
        ),
      ),
    );
  }
}
