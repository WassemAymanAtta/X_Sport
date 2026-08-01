import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:x_sport/core/constants/app_colors.dart';

class ProductCard extends StatelessWidget {
 final String title;
  final String subtitle;
  final String imageUrl;
  final String price;
  final VoidCallback? onTap;
 const ProductCard({
   super.key,
   required this.subtitle,required this.imageUrl,required this.price, required this.title,this.onTap,});

 @override
 Widget build(BuildContext context) {
   return
     GestureDetector(
       onTap: onTap,
       child:
     Container(
       padding: const EdgeInsets.all(12),     width: 150,
     decoration: BoxDecoration(
       color: AppColors.darkSurface,
       borderRadius: BorderRadius.circular(20),
     ),
     child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [ClipRRect(
         borderRadius: BorderRadius.circular(15),
         child: Image.asset(
           imageUrl,
           height: 100,
           width: double.infinity,
           fit: BoxFit.cover,
         ),
       ),
         const SizedBox(height: 8),
         Text(
           title,
           style: const TextStyle(
             color: AppColors.white,
             fontSize: 20,
             fontWeight: FontWeight.bold,
           ),
         ),
         Text(
           subtitle,
           style: const TextStyle(
             fontSize: 16,
             color: AppColors.secondaryText,
             fontWeight: FontWeight.bold,
           ),
         ),
         const SizedBox(height: 8),
         Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
           Text(
             price,
             style: const TextStyle(
               fontSize: 14,
               color: AppColors.primary,
               fontWeight: FontWeight.bold,

             ),
           ),
           CircleAvatar(
               radius: 20,
               backgroundColor: AppColors.primary,
               child:const Icon(
                 Icons.add,
                 color: AppColors.black,
                 size: 22,
               ),

         ),
       ]
     ),
   ]
     )
     )
   );
 }
}