// import 'package:flutter/material.dart';
// import 'package:iot/app_color.dart';

// class ContainerWidget extends StatelessWidget {
//   final String title;
//   final String value;
//   final String state ;
//   IconData iconData;
//    ContainerWidget({super.key, required this.title, required this.value, required this.state, required this.iconData});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Container(
//                   width: 280,
//                   height: 200,
                  
//                   decoration: BoxDecoration(
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.5),
//                         spreadRadius: 2,
//                         blurRadius: 5,
//                         offset: Offset(0, 3), // changes position of shadow
//                       ),
//                     ],
//                    // shape: BoxShape.circle,
//                    borderRadius: BorderRadius.circular(20),
//                     color: AppColor.containerColor,
                    
//                   ),
//                   child: Center(
//                     child: Column(
//                       children: [
                            
//                       SizedBox(height: 5,),
//                       Icon( iconData,
//                       size: 50,color: AppColor.humidityColor,),
//                       SizedBox(height: 10,),
//                        Text(
//                           title,
//                           style: TextStyle(
//                             fontSize: 32,
//                             color: AppColor.textColor,
//                           ),
//                         ),
//                         Text(
//                           value,
//                           style: TextStyle(
//                             fontSize: 32,
//                             color: AppColor.headerTextColor,
//                           ),
//                         ),
//                         ElevatedButton(onPressed: (){}, child: Text(state),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColor.buttonColor,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                         ),)
                        
//                       ],
//                     ),
//                   ),
//                 ),
//     );
//   }
// }