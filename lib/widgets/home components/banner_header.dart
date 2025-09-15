// import 'package:flutter/material.dart';

// class BannerHeader extends StatelessWidget {
//   final double width;
//   final double height;

//   const BannerHeader({
//     super.key,
//     required this.width,
//     required this.height,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.all(width * 0.03),
//       height: height * 0.25,
//       clipBehavior: Clip.hardEdge,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.05),
//       ),
//       child: Stack(
//         children: [
//           Image.network(
//             'https://media.licdn.com/dms/image/v2/C511BAQHrD9w5-duPUw/company-background_10000/company-background_10000/0/1584495789993/ropoint_cover',
//             height: height * 0.25,
//             width: double.infinity,
//             fit: BoxFit.cover,
//           ),
//           Container(
//             height: height * 0.25,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.black.withOpacity(0.6),
//                   Colors.transparent,
//                   Colors.black.withOpacity(0.5),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),
//           Positioned.fill(
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "IF YOU NEED ANY RO WATER PURIFIER SOLUTION,\nWE ARE AVAILABLE FOR YOU",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: width * 0.035,
//                       fontWeight: FontWeight.w600,
//                       height: 1.4,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.01),
//                   Text(
//                     "09999988877",
//                     style: TextStyle(
//                       color: Colors.orangeAccent,
//                       fontSize: width * 0.045,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
