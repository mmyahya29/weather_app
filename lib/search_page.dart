import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'weather.dart';
import 'provider.dart';

class search extends StatefulWidget {
  final WidgetRef ref;
  search({required this.ref});

  @override
  State<search> createState() => _searchstate();
}

class _searchstate extends State<search> {
  var arr = [
    'Lahore',
    'Sargodha',
    'Karachi',
    'Islamabad',
    'Peshawar',
    'Quetta',
  ];

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Color(0xFFFFFFFF),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0).r,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 80.h),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 0.0).r,
                child: Container(
                  height: 70.h,
                  width: MediaQuery.of(context).size.width - 40,
                  child: TextFormField(
                    controller: _controller,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      fillColor: const Color(0xFF42006C),
                      filled: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0.r),
                          borderSide: BorderSide.none),
                      suffixIcon: IconButton(
                        onPressed: () {
                          _controller.text = _controller.text.replaceAll(' ', '');
                          widget.ref
                              .read(weatherNotifierProvider.notifier)
                              .changeCity(_controller.text);
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.search),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
             Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        widget.ref
                            .read(weatherNotifierProvider.notifier)
                            .changeCity(arr[index]);
                        Navigator.pop(context);
                      },
                      child: ListTile(
                        title: Text(
                          arr[index],
                          style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios,color: Colors.white,),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(
                      height: 5.h,
                      thickness: 0,
                    );
                  },
                  itemCount: arr.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
