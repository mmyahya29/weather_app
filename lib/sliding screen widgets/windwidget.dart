import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weatherapp/provider.dart';
import 'package:weatherapp/weather.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'dart:ui';
import 'package:flutter_compass/flutter_compass.dart';
import 'dart:math' as math;

Widget wind(WeatherDataList? wt, WidgetRef ref) {
  final double windSpeed;
  final String direction; // e.g., 'N', 'E', 'S', 'W'
  return Padding(
    padding: const EdgeInsets.fromLTRB(24, 35, 24, 20).r,
    child: Container(
      width: 160.w,
      height: 160.h,
      decoration: BoxDecoration(
        color: Color(0x5C6D31B1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white,
          width: 0.3.w,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 10.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 10.w,
              ),
              Icon(
                Icons.air,
                size: 30.r,
                color: Colors.grey,
              ),
              SizedBox(
                width: 10.w,
              ),
              Text(
                'WIND',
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
          Stack(
            children: [
              // StreamBuilder<double?>(
              //   stream: FlutterCompass.events,
              //   builder: (context, snapshot) {
              //     if (snapshot.hasData) {
              //       double? direction = snapshot.data;
              //
              //       // If device doesn't support compass
              //       if (direction == null)
              //         return Text("Device does not have sensors");
              //
              //       return Transform.rotate(
              //         angle: (direction * (math.pi / 180) * -1),
              //         child: Image.asset(
              //           'assets/compass.png',  // Your compass image
              //           fit: BoxFit.contain,
              //         ),
              //       );
              //     } else {
              //       return CircularProgressIndicator();
              //     }
              //   },
              // ),
              CustomPaint(
                size: Size(80, 80),
                painter: CompassPainter(),
              ),
              Positioned(
                top: 38.h,
                left: 22.w,
                child: Center(
                    child: Text(
                  '${wt?.wind?.speed} Km/h',
                  style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                )),
              )
            ],
          ),
        ],
      ),
    ),
  );
}

class CompassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw outer circle
    canvas.drawCircle(size.center(Offset.zero), size.width / 2, paint);

    // Draw direction lines
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    final directions = ['N', 'E', 'S', 'W'];
    final offsets = [
      Offset(size.width / 2, 0),
      Offset(size.width, size.height / 2),
      Offset(size.width / 2, size.height),
      Offset(0, size.height / 2),
    ];

    for (int i = 0; i < directions.length; i++) {
      textPainter.text = TextSpan(
        text: directions[i],
        style: TextStyle(color: Colors.white, fontSize: 12),
      );
      textPainter.layout();
      textPainter.paint(canvas, offsets[i] - Offset(6, 6));
    }

    // Draw arrow line (for example pointing to 'W')
    final Paint arrowPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;
    canvas.drawLine(
      size.center(Offset.zero),
      size.center(Offset(-size.width / 4, 0)),
      arrowPaint,
    );
    canvas.drawLine(
      size.center(Offset.zero),
      size.center(Offset(size.width / 4, 0)),
      arrowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

//
// Widget wind(){
//   return Padding(
//     padding: const EdgeInsets.fromLTRB(24, 20, 24, 0).r,
//     child: Container(
//       height: 160.h,
//       width: 160.w,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20).r,
//         border: Border.all(
//           color: Colors.white,
//           width: 0.3.w,
//         ),
//         color: Color(0x516800AF),
//       ),
//     ),
//   );
// }
