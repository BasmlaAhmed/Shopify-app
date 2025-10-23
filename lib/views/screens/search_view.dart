import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_cubit.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_state.dart';
import 'package:store_app_cubit_api/views/screens/product_details.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  TextEditingController textController = TextEditingController();
  List filteredProducts = [];
  List allProducts = [];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<StoreCubit>().state;
    if (state is StoreSuccess) {
      allProducts = state.storeData;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Search", style: GoogleFonts.acme(fontSize: 30.sp)),
      ),
      body:
          state is StoreSuccess
              ? Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      onChanged: (value) {
                        final results =
                            allProducts
                                .where(
                                  (item) => item.title.toLowerCase().contains(
                                    value.toLowerCase(),
                                  ),
                                )
                                .toList();
                        setState(() {
                          filteredProducts = results;
                        });
                      },
                      cursorColor: Colors.black,
                      controller: textController,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, size: 25.w),
                        hintText: "Search for item...",
                        suffixIcon:
                            textController.text.isNotEmpty
                                ? IconButton(
                                  onPressed: () {
                                    textController.clear();
                                    setState(() {
                                      filteredProducts = [];
                                    });
                                  },
                                  icon: Icon(Icons.clear),
                                )
                                : null,
                        hintStyle: GoogleFonts.notoSans(
                          color: Colors.black54,
                          fontSize: 15.sp,
                        ),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 240, 248, 245),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.black,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.grey.shade400,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount:
                          textController.text.isEmpty
                              ? allProducts.length
                              : filteredProducts.length,
                      itemBuilder: (context, index) {
                        final item =
                            textController.text.isEmpty
                                ? allProducts[index]
                                : filteredProducts[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => ProductDetails(product: item),
                              ),
                            );
                          },
                          child: Card(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    item.image,
                                    fit: BoxFit.contain,
                                    width: 100.w,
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
                                  style: GoogleFonts.notoSans(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
              : Center(child: CircularProgressIndicator()),
    );
  }
}
