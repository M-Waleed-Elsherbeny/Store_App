import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/features/home/ui/cubit/products_cubit.dart';
import 'package:store_app/features/home/ui/cubit/products_state.dart';
import 'package:store_app/features/home/ui/widgets/custom_card_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<ProductsCubit, ProductsState>(
            listener: (context, state) {
          if (state is GetAllProductsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMsg),
                backgroundColor: Colors.red,
              ),
            );
          }
        }, builder: (context, state) {
          return state is GetAllProductsLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.kPrimaryColor,
                  ),
                )
              : state is GetAllProductsSuccess && state.products.isNotEmpty ?
                   Column(
                      children: [
                        Expanded(
                          child: GridView.builder(
                              itemCount: state.products.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                mainAxisExtent: 350,
                              ),
                              itemBuilder: (context, index) {
                                return CustomCardView(
                                  title: state.products[index].title,
                                  description: state.products[index].description,
                                  imageUrl: state.products[index].imageUrl,
                                  price: state.products[index].price.toString(),
                                );
                              }),
                        ),
                      ],
                    ) : const Center(child: Text("No products"))
                  ;
        }),
      ),
    );
  }
}
