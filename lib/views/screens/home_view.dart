import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_cubit.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_state.dart';
import 'package:store_app_cubit_api/views/screens/product_details.dart';
import 'package:store_app_cubit_api/views/screens/search_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<StoreCubit>().getData();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Shopify", style: GoogleFonts.acme(fontSize: 30.sp)),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SearchView()),
                );
              },
              icon: Icon(Icons.search_outlined, size: 27.w),
            ),
          ],

          bottom: TabBar(
            isScrollable: true,
            indicatorColor: const Color.fromARGB(255, 38, 198, 150),
            labelPadding: EdgeInsets.only(right: 20),
            labelColor: const Color.fromARGB(255, 38, 198, 150),
            tabs: [
              Tab(text: "Jewelry"),
              Tab(text: "Women's Clothes"),
              Tab(text: "Electronics"),
              Tab(text: "Men's clothes"),
            ],
          ),
        ),
        body: BlocBuilder<StoreCubit, StoreState>(
          builder: (context, state) {
            if (state is StoreLoading) {
              return Center(child: CircularProgressIndicator(color: const Color.fromARGB(255, 38, 198, 150)));
            } else if (state is StoreFailure) {
              return Text(state.errorMsg.toString());
            } else if (state is StoreSuccess) {
              final products = state.storeData;

              final jewelry =
                  products
                      .where((element) => element.category == 'jewelery')
                      .toList();

              final women =
                  products
                      .where(
                        (element) => element.category == 'women\'s clothing',
                      )
                      .toList();

              final electronics =
                  products
                      .where((element) => element.category == 'electronics')
                      .toList();

              final men =
                  products
                      .where((element) => element.category == 'men\'s clothing')
                      .toList();

              return TabBarView(
                children: [
                  productList(jewelry),
                  productList(women),
                  productList(electronics),
                  productList(men),
                ],
              );
            } else {
              return Center();
            }
          },
        ),
      ),
    );
  }
}

Widget productList(List list) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetails(product: item),
              ),
            );
          },
          child: Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.network(
                        item.image,
                        fit: BoxFit.contain,
                        width: 100.w,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    item.title,
                    style: GoogleFonts.notoSans(fontSize: 14.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "\$${item.price}",
                    style: GoogleFonts.notoSans(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
