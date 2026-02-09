import 'package:flutter/material.dart';
import 'package:countrydialselector/countrydialselector.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Your design size (iPhone 11 Pro)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          home: Scaffold(
            appBar: AppBar(title: const Text('Package Test')),
            body: Center(
              child: CountryPickerWheel(
                initialCountry: const CountryData(
                  name: 'Nigeria',
                  dialCode: '+234',
                ),
                selectedTextColor: Colors.green,
                unselectedTextColor: Colors.grey,
                borderColor: Colors.green,
                onSelected: (country) {
                  debugPrint('${country.name} → ${country.dialCode}');
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
