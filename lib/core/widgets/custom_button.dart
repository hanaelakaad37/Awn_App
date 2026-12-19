import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final double radius,width , height,fontsize;
  final Color btnColor;
  final Color btnTextColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.radius,
    required this.width,
    required this.height,
     this.fontsize =20,
     this.btnColor =  Colors.white,
    this.btnTextColor  = const Color(0xFF64748B),
    this.prefixIcon,
    this.suffixIcon,

  });

  @override
  Widget build(BuildContext context) {
    final theme= Theme.of(context);
    return ElevatedButton(
        onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(width, height),
        backgroundColor: btnColor,
        side: BorderSide(color: btnColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius))
      ),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          prefixIcon != null? prefixIcon!:SizedBox(width: 0,),


          Text(
            text,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: btnTextColor,
              fontSize: fontsize,
            ),
          ),
          SizedBox(width: 8,),
          suffixIcon != null? suffixIcon!:SizedBox(width: 0,),
        ],

          )
        );
  }
}
