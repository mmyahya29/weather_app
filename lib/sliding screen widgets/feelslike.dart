import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weatherapp/provider.dart';
import 'package:weatherapp/weather.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'dart:ui';
import 'dart:math';

Widget feelslike(WeatherDataList? wt, WidgetRef ref){

  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 20).r,
    child: Container(
      height: 160.h,
      width: 160.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20).r,
        border: Border.all(
          color: Colors.white,
          width: 0.3.w,
        ),
        color: Color(0x5C6D31B1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: 10.w,),
              Icon(
                Icons.thermostat,
                size: 30.r,
                color: Colors.grey,
              ),
              SizedBox(
                width: 10.w,
              ),
              Text(
                'FEELS LIKE',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            children: [
              SizedBox(width: 20.w,),
              Text(
                '${wt?.main?.feelsLike?.toInt()}°',
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h,),
          Container(
            height: 1.h,
            width: 160.w,
            color: Colors.grey,
          ),
          SizedBox(height: 10.h,),
          InkWell(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'See more',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 30.r,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}