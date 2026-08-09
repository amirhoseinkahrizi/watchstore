import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
  
extension  Sizedboxexteions on double {

 SizedBox get height=> SizedBox(height:toDouble());
SizedBox get  width => SizedBox( width: toDouble(),);

}


extension IntelExtention on int {
  String get seperateWithComma {
  final number=NumberFormat.decimalPattern();
  return number.format(this);


}
    
}