import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weatherapp/provider.dart';
import 'package:weatherapp/weather.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'dart:ui';

Widget hourwidget(WeatherDataList? wt, WidgetRef ref) {
  int? dt=wt?.dt;
  DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(dt!* 1000);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20).r,
    child: InkWell(
        onTap: () {},
        child: Container(
          // height: 10.h,
          width: 60.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  // Shadow color with opacity
                  spreadRadius: 2,
                  // Spread radius
                  blurRadius: 5,
                  // Blur radius
                  offset: Offset(5, 5),
                )
              ],
              color: (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)
                  ? Color(0xE8563CB6)
                  : Color(0x5C6D31B1),
              border: Border.all(
                color: Colors.white,
                width: 0.3.w,
              )),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)
                Text(
                  'Now',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              if (dateTime.hour > 12 && (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)==false )
                Text(
                  '${dateTime.hour - 12} PM',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              if (dateTime.hour == 12 && (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)==false)
                Text(
                  '${dateTime.hour} PM',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              if (dateTime.hour < 12 && (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)==false)
                Text(
                  '${dateTime.hour} AM',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              if (dateTime.day == 0 && (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)==false)
                Text(
                  '12 PM',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                Image.network(
                  'http://openweathermap.org/img/w/${wt?.weather?[0].icon}.png',
                  height: 50.h,
                ),
              Text(
                '${wt?.main?.temp?.toInt()}°',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        )),
  );
}

Widget weekwidget(WeatherDataList? wt, WidgetRef ref) {
  int? dt=wt?.dt;
  DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(dt!* 1000);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20).r,
    child: InkWell(
        onTap: () {},
        child: Container(
          // height: 10.h,
          width: 60.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  // Shadow color with opacity
                  spreadRadius: 2,
                  // Spread radius
                  blurRadius: 5,
                  // Blur radius
                  offset: Offset(5, 5),
                )
              ],
              color: (dateTime.hour >= DateTime.now().hour && dateTime.hour-3 <= DateTime.now().hour && dateTime.day == DateTime.now().day)
                  ? Color(0xE4563CB6)
                  : Color(0x5C6D31B1),
              border: Border.all(
                color: Colors.white,
                width: 0.3.w,
              )),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (dateTime.day==DateTime.now().day)
                Text(
                  'Today',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              if (dateTime.day!=DateTime.now().day)
                Text(
                  '${dateTime.day } Sep',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              Image.network(
                'http://openweathermap.org/img/w/${wt?.weather?[0].icon}.png',
                height: 50.h,
              ),
              Text(
                '${wt?.main?.temp?.toInt()}°',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        )),
  );
}
