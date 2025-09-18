// import 'package:flutter/material.dart';

// class ServiceCard extends StatelessWidget {
//   final String title;
//   final String rate;
//   final String description;
//   final double width;
//   final double height;
//   final VoidCallback? onTap;

//   const ServiceCard({
//     super.key,
//     required this.title,
//     required this.rate,
//     required this.description,
//     required this.width,
//     required this.height,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         width: width * 0.5,
//         margin: const EdgeInsets.only(right: 14, bottom: 10),
//         padding: EdgeInsets.all(width * 0.04),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 fontWeight: FontWeight.w700,
//                 fontSize: width * 0.04,
//                 color: Colors.black87,
//               ),
//             ),
//             SizedBox(height: height * 0.006),
//             Text(
//               description,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontSize: width * 0.032,
//                 height: 1.3,
//               ),
//             ),
//             const Spacer(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "₹$rate",
//                   style: TextStyle(
//                     color: Colors.orange.shade700,
//                     fontWeight: FontWeight.bold,
//                     fontSize: width * 0.042,
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: width * 0.04,
//                     vertical: height * 0.004,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     "Book Now",
//                     style: TextStyle(
//                       color: Colors.blue.shade700,
//                       fontSize: width * 0.03,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
