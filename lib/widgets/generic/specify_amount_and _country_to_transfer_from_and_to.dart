import 'package:flutter/material.dart';

import 'logo_and_text_pair_widget.dart';

/// 'SetAmountAndTransferCountries' Contained..
class SpecifyAmountAndCoutryToTransferFromAndTo extends StatelessWidget {
  const SpecifyAmountAndCoutryToTransferFromAndTo({
    Key? key,
    required this.initialValue,
    required this.title,
    required this.countryImageAddress,
    required this.countryCurrency,
    required this.marginTop
  }) : super(key: key);

  final String title;
  final String initialValue;
  final String countryImageAddress;
  final String countryCurrency;
  final double marginTop;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.only(
          top: marginTop
      ),
      shape: RoundedRectangleBorder(
          side: BorderSide(
              width: 1,
              color: Color(0xFFECECEC)
          ),
          borderRadius: BorderRadius.circular(
              8
          )
      ),

      /// Row containing elements that help specify AMOUNT to be sent | received
      /// and COUNTRY from which it's being sent or country that's receiving it it should be sent to..
      child: SizedBox(
          height: 77,
          width: 303,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 17
            ),
            child: Row(
              children: [

                /// Sized Box - first spacing
                SizedBox(
                    width: 20,
                    height: 77
                ),


                /// Padding Containing - 'You Send' or 'They Receive & the
                /// equivalent Numeric amount..
                SizedBox(
                  width: 200,
                  height: 45,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      /// Title - Text -> 'You send' or "They Receive"
                      SizedBox(
                          child: Text(
                              title,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFFAAAAAA)
                              )
                          )
                      ),

                      /// Amount to be sent or received - Number(Text) -
                      /// TextFormField...

                      ///* futureImplement:
                      /// 1. global key, validator & data
                      /// saving..
                      /// 2. make initial value go away on tap
                      SizedBox(
                        width: 200,
                        height: 21,
                        child: TextFormField(
                          // key: ,
                          initialValue: initialValue,
                          style: TextStyle(
                              fontSize: 20
                          ),
                          cursorColor: Color(0xFF5551FE),
                          decoration: InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: OutlineInputBorder(
                                  borderSide: BorderSide.none
                              )
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                ///* futureImplement: make country symbol and currency
                /// automatically retrievable...
                LogoAndTextPairWidget(
                    logoImageAddress: countryImageAddress,
                    text: countryCurrency
                )
              ],
            ),
          )
      ),
    );
  }
}

