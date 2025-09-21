import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weatherapp/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'search_page.dart';
import 'package:weatherapp/sliding%20screen%20widgets/feelslike.dart';
import 'package:weatherapp/sliding%20screen%20widgets/humidity.dart';
import 'package:weatherapp/sliding%20screen%20widgets/precipation.dart';
import 'package:weatherapp/sliding%20screen%20widgets/windwidget.dart';
import 'package:weatherapp/weather.dart';
import 'dart:ui';
import 'sliding screen widgets/current_weather_widget.dart';
import 'package:http/http.dart' as http;

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  double panelposition = 0.0;

  @override
  Widget build(BuildContext context) {
    ref.listen<WeatherResponse>(weatherNotifierProvider,
            (prev, weatherResponse) {});

    final weatherResponseAsyncValue = ref.watch(filteredHourlyResponseProvider);
    final currentDataAsyncValue = ref.watch(currentDataProvider);
    final weekweather = ref.watch(filteredWeeklyResponseProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () {
          return Future.wait([
            ref.refresh(filteredHourlyResponseProvider.future),
            ref.refresh(filteredWeeklyResponseProvider.future),
            ref.refresh(currentDataProvider.future),
          ]);
        },
        child: weatherResponseAsyncValue.when(
          data: (weatherResponse) {
            return Stack(
              children: [
                // Background Image
                Container(
                  height: MediaQuery
                      .of(context)
                      .size
                      .height,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: AspectRatio(
                    aspectRatio: 10 / 20,
                    child: Image.asset(
                      'assets/images/background.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Sliding Up Panel
                SlidingUpPanel(
                  panel: Column(
                    children: [
                      SizedBox(height: 30.h),
                      Container(
                        height: 4.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0x6FAFAFAF),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      // Conditional Display of City and Temperature Info
                      if (panelposition > 0)
                        Opacity(
                          opacity: panelposition,
                          child: AnimatedContainer(
                            duration: Duration(microseconds: 1),
                            height: 200.h,
                            width: 340.w,
                            child: Column(
                              children: [
                                SizedBox(height: 40.h),
                                Text(
                                  '${weatherResponse.city?.name}',
                                  style: TextStyle(
                                    fontSize: 40.sp,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '${currentDataAsyncValue.value?.main?.temp
                                      ?.toInt()}° | ${currentDataAsyncValue
                                      .value?.weather?[0].description}',
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      // Main Weather Details Section
                      Stack(
                        children: [
                          Center(
                            child: Opacity(
                              opacity: panelposition,
                              child: Container(
                                height: MediaQuery
                                    .of(context)
                                    .size
                                    .height - 315.h,
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width - 40.w,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xA5C009E),
                                      Color(0x4F5C009E),
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Opacity(
                            opacity: panelposition,
                            child: Container(
                              height: MediaQuery
                                  .of(context)
                                  .size
                                  .height - 315.h,
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 10.h),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 0.0, horizontal: 30).r,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              ref.read(weatherNotifierProvider
                                                  .notifier).switchHourly();
                                            },
                                            child: Container(
                                              height: 20.h,
                                              child: Text(
                                                'Hourly Forecast',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w300,
                                                ),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              ref.read(weatherNotifierProvider
                                                  .notifier).switchWeekly();
                                            },
                                            child: Container(
                                              height: 20.h,
                                              child: Text(
                                                'Weekly Forecast',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w300,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    Container(
                                      height: 0.3.h,
                                      width: MediaQuery
                                          .of(context)
                                          .size
                                          .width,
                                      color: Colors.white,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10).r,
                                      child: Container(
                                        width: MediaQuery
                                            .of(context)
                                            .size
                                            .width,
                                        height: 200.h,
                                        child: (ref
                                            .watch(
                                            weatherNotifierProvider.notifier)
                                            .hrly == true) ?
                                        ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context, index) {
                                            return hourwidget(
                                                weatherResponse.list?[index],
                                                ref);
                                          },
                                          itemCount: weatherResponse.list
                                              ?.length,
                                        ) : ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context, index) {
                                            return weekwidget(
                                                weekweather.value?.list?[index],
                                                ref);
                                          },
                                          itemCount: weekweather.value?.list
                                              ?.length,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),
                                    Row(
                                      children: [
                                        wind(currentDataAsyncValue.value, ref),
                                        precipation(
                                            currentDataAsyncValue.value, ref),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        feelslike(
                                            currentDataAsyncValue.value, ref),
                                        humidity(
                                            currentDataAsyncValue.value, ref),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  collapsed: Stack(
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 60.h),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 0.0, horizontal: 30).r,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    ref.read(weatherNotifierProvider.notifier)
                                        .switchHourly();
                                  },
                                  child: Container(
                                    height: 20.h,
                                    child: Text(
                                      'Hourly Forecast',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    ref.read(weatherNotifierProvider.notifier)
                                        .switchWeekly();
                                  },
                                  child: Container(
                                    height: 20.h,
                                    child: Text(
                                      'Weekly Forecast',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Container(
                            height: 0.3.h,
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            color: Colors.white,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10)
                                .r,
                            child: Container(
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: 200.h,
                              child: (ref
                                  .watch(weatherNotifierProvider.notifier)
                                  .hrly == true) ?
                              ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return hourwidget(
                                      weatherResponse.list?[index], ref);
                                },
                                itemCount: weatherResponse.list?.length,
                              ) : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return weekwidget(
                                      weekweather.value?.list?[index], ref);
                                },
                                itemCount: weekweather.value?.list?.length,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Positioned(
                      //   bottom: 0,
                      //   child: ClipPath(
                      //     clipper: TopCurvedClipper(),
                      //     child: Container(
                      //       height: 130.4.h,
                      //       width: MediaQuery.of(context).size.width,
                      //       decoration: BoxDecoration(color: Color(0xECFFFFFF)),
                      //     ),
                      //   ),
                      // ),
                      Positioned(
                        bottom: 0,
                        child: ClipPath(
                          clipper: TopCurvedClipper(),
                          child: Container(
                            height: 130.h,
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            decoration: BoxDecoration(color: Color(0x9465479A)),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        child: Container(
                          height: 80.h,
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.menu_book_sharp),
                                iconSize: 30.r,
                                color: Colors.white,
                              ),
                              Container(
                                height: 60.h,
                                width: 60.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) =>
                                          search(ref: ref)),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xB87734C3),
                                    foregroundColor: Colors.white,
                                    shadowColor: Colors.black,
                                    elevation: 4,
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size(60.r, 60.r),
                                    shape: CircleBorder(),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    size: 40.r,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.list),
                                iconSize: 30.r,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  onPanelSlide: (position) {
                    setState(() {
                      panelposition = position;
                    });
                  },
                  onPanelOpened: () {},
                  onPanelClosed: () {},
                  body: Container(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 120.h),
                          Text(
                            '${weatherResponse.city?.name}',
                            style: TextStyle(
                              fontSize: 38.sp,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            ' ${currentDataAsyncValue.value?.main?.temp
                                ?.toInt()}°',
                            style: TextStyle(
                              fontSize: 44.sp,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${currentDataAsyncValue.value?.weather?[0]
                                .description}',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'H:${currentDataAsyncValue.value?.main?.tempMax
                                    ?.toInt()}° ',
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'L:${currentDataAsyncValue.value?.main?.tempMin
                                    ?.toInt()}°',
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  parallaxEnabled: true,
                  parallaxOffset: 1.0,
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(50.0)),
                  border: Border.all(
                    color: Colors.white,
                    width: 0.5,
                  ),
                  color: Color(0x476D31B1),
                  backdropEnabled: true,
                  backdropColor: Colors.black,
                  backdropOpacity: 0.3,
                  maxHeight: MediaQuery
                      .of(context)
                      .size
                      .height - 70.h,
                  minHeight: MediaQuery
                      .of(context)
                      .size
                      .height / 2.3.h,
                ),
              ],
            );
          },
          loading: () => Center(child: CircularProgressIndicator()),
          error: (e, stack) => Center(child: Text('Error: $e')),
        ),
      ),
    );
  }
}

class TopCurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.moveTo(0, 0); // Start at the left edge, at top
    path.quadraticBezierTo(
      size.width / 2, // Control point horizontally centered
      80.h, // Control point at the top of the container
      size.width, // End point at the right edge
      0, // End point vertically positioned like the start
    );
    path.lineTo(size.width, size.height); // Move down to the bottom right
    path.lineTo(0, size.height); // Move left to the bottom left
    path.close(); // Complete the path

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
