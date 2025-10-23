import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_app_cubit_api/data/model/store_model.dart';

class ProductDetails extends StatefulWidget {
  final StoreModel product;
  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.product.category.toUpperCase(),
          style: GoogleFonts.acme(fontSize: 22.sp),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.product.title,
                style: GoogleFonts.notoSans(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10.h),
              Center(
                child: SizedBox(
                  width: 200.w,
                  height: 200.h,
                  child: Image.network(
                    widget.product.image,
                    fit: BoxFit.contain,
                    width: 100.w,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Text("Price", style: GoogleFonts.notoSans(fontSize: 14.sp)),
              Text(
                "\$${widget.product.price}",
                style: GoogleFonts.notoSans(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                widget.product.description,
                style: GoogleFonts.notoSans(fontSize: 14.sp),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Container(
                    width: 50.w,
                    height: 40.h,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black),
                    ),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          if (counter > 0) {
                            counter--;
                          }
                        });
                      },
                      icon: Icon(Icons.remove),
                    ),
                  ),
                  Text(
                    "$counter",
                    style: GoogleFonts.notoSans(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 10),
                    width: 50.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black),
                    ),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          counter++;
                        });
                      },
                      icon: Icon(Icons.add),
                    ),
                  ),
                  SizedBox(width: 100.w),
                  Icon(Icons.star, color: Colors.yellow),
                  Text("3.3", style: GoogleFonts.notoSans(fontSize: 14.sp)),
                  Text(
                    " (203)",
                    style: GoogleFonts.notoSans(color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
