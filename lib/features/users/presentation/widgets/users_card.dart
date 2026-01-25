// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class UsersCard extends StatelessWidget {
//   final List<String> info ;
//   final Function()? onTap;

//   const UsersCard({super.key,  required this.info , this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Card(
//         color: const Color.fromARGB(255, 226, 200, 255),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15.0),
//         ),
      
//         child: ListTile(
//           title: Text("${info[0]} ${info[1]}" , 
//           textAlign: TextAlign.center ,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
            
//           ),),
//           subtitle: Column(
//             children: [
//               const Divider(color: Colors.white,),
//               Text(info[2]),
      
//               Text(info[3]),
//               Text(info[4]),
//             ],
//           ),
      
//         ),
//       ),
//     );
//   }
// }