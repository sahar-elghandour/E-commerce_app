import 'package:flutter/material.dart';

import '../../../core/utils/app-styles.dart';

class MainErrorWidget extends StatelessWidget {

  final String errorMessage;
  final VoidCallback? onTryAgain ;
  const MainErrorWidget({super.key, required this.errorMessage, this.onTryAgain});
  @override

  Widget build (BuildContext context) {

    return Column(
      children: [
      Text(errorMessage,

      style: AppStyles.med14primary), // Text
    onTryAgain !=null?
    ElevatedButton(onPressed: onTryAgain,

    child: Text('Try Again',

    style: AppStyles.med14primary

    )):Container()
      ]);


    // Column

    }
}