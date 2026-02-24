import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/features/home/data/cubit/products_cubit.dart';
import 'package:store_app/features/home/data/cubit/products_state.dart';
import 'package:store_app/features/home/data/models/products_model.dart';
import 'package:store_app/features/home/ui/widgets/custom_card_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductsModel> products =
        context.watch<ProductsCubit>().products;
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
              : products.isEmpty
                  ? const Center(child: Text("No products"))
                  : Column(
                      children: [
                        Expanded(
                          child: GridView.builder(
                              itemCount: products.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                mainAxisExtent: 350,
                              ),
                              itemBuilder: (context, index) {
                                return CustomCardView(
                                  title: products[index].title,
                                  description: products[index].description,
                                  imageUrl: products[index].imageUrl,
                                  price: products[index].price.toString(),
                                );
                              }),
                        ),
                      ],
                    );
        }),
      ),
    );
  }
}
