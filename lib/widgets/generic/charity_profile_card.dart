import 'package:flutter/material.dart';

import '../more/string_and_other_string_content_or_'
    'other_widget_flexible_pair.dart';

import 'blue_themed_button_customizableColor.dart';

/// Charity Profile Info Card
class CharityProfileInfoCard extends StatelessWidget {
  const CharityProfileInfoCard({
    Key? key,
    required this.isLandingPageCurrentPage,

  }) : super(key: key);

  /// if the current page is landing page,
  final bool isLandingPageCurrentPage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 40,
      ),
      child: Container(
        height: isLandingPageCurrentPage ? 205 : 250,
        width: 303,
        padding: EdgeInsets.only(
          top: 33,
          left: 25,
          right: 25,
        ),
        decoration: BoxDecoration(
          border: Border.all(
              color: Color(0xFFECECEC),
              width: 1
          ),
          borderRadius: BorderRadius.circular(
              8
          ),
          // gradient: LinearGradient(
          //   colors: [
          //     Color(0xFFB9E5FF).withOpacity(.4),
          //     Color(0xFF5D7380).withOpacity(.05)
          //   ],
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight
          // )
        ),
        child: Column(
          children: [

            /// Charity & Charity Points
            StringAndOtherStringContentOrOtherWidgetFlexiblePair(
              firstString: 'Charity Points',
              fontSizeFirstString: 14,

              ///* futureImplement:
              /// 1. ensure the text box can accommodate..
              /// 2. retrieve the charity points number automatically..
              /// up to 7 characters..
              /// 3. make 100 pounds equal one point
              otherWidget: SizedBox(
                child: Text(
                  '1,000',
                  style: TextStyle(
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ),

            if (!isLandingPageCurrentPage)
            /// Number of Lives Impacted
              Padding(
                padding: const EdgeInsets.only(
                    top: 20
                ),
                child: StringAndOtherStringContentOrOtherWidgetFlexiblePair(
                  firstString: 'Lives Impacted (Approx)',
                  fontSizeFirstString: 14,

                  ///* futureImplement:
                  /// 1. ensure the text box can accommodate
                  /// 2. retrieve the number of Number of Lives Impacted
                  /// automatically
                  /// up to 7 characters..
                  otherWidget: SizedBox(
                    width: double.infinity,
                    child: Text(
                      '1,000',
                      style: TextStyle(
                          fontSize: 14
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
              ),

            /// Number of Perks Unlocked (text, and number)
            Padding(
              padding: const EdgeInsets.only(
                  top: 20
              ),
              child: StringAndOtherStringContentOrOtherWidgetFlexiblePair(
                firstString: 'Perks Unlocked',
                fontSizeFirstString: 14,

                ///* futureImplement:
                /// 1. ensure the text box can accommodate
                /// 2. retrieve the number of perks unlocked automatically
                /// up to 7 characters..
                otherWidget: SizedBox(
                  width: double.infinity,
                  child: Text(
                    '100',
                    style: TextStyle(
                        fontSize: 14
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ),
            ),

            /// Ranking (text, and number)
            Padding(
              padding: const EdgeInsets.only(
                  top: 20
              ),
              child: StringAndOtherStringContentOrOtherWidgetFlexiblePair(
                firstString: 'Ranking',
                fontSizeFirstString: 14,

                ///* futureImplement:
                /// 1. ensure the text box can accommodate
                /// 2. retrieve the ranking number automatically..
                /// up to 7 characters..
                otherWidget: SizedBox(
                  width: double.infinity,
                  ///* Note: kept the row widget in case the an icon needs to be
                  /// added in the future.. date: 01/11/2022..
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      // Icon(
                      //   Icons.workspace_premium_rounded,
                      //   size: 20,
                      // ),

                      /// Rank Number
                      Text(
                        '10',
                        style: TextStyle(
                            fontSize: 14
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (isLandingPageCurrentPage)
            /// 'Add Card' & 'Go to Charity Profile' Button
            ///* futureImplement: implment navigations | navigator.of(context)..
              AddCardAndGoToCharityProfileButtons(),

            if (!isLandingPageCurrentPage)
              ShowCertificate()

          ],
        ),
      ),
    );
  }
}

class AddCardAndGoToCharityProfileButtons extends StatelessWidget {
  const AddCardAndGoToCharityProfileButtons({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 3
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          ///* futureImplement: ensure a navigation function is
          /// specified to 'Add card' page..

          /// 'Add Card' button
          FullWidthBlueThemedButtonCustomizable(
            buttonText: 'Add Card',
            textSize: 12,
            heightToApplyToButton: 30,
            marginTopToApplyToButton: 16,
            widthToApplyToButton: 90,

          ),

          ///* futureImplement: ensure a navigation function is
          /// specified to the charity profile page..

          /// 'Go to Charity Profile' button
          FullWidthBlueThemedButtonCustomizable(
            buttonText: 'Go to Charity Profile',
            textSize: 12,
            buttonTextColor: Colors.black,
            linearGradientLeftColor: Colors.white,
            linearGradientRightColor: Colors.white,
            heightToApplyToButton: 30,
            widthToApplyToButton: 150,
            marginTopToApplyToButton: 16,
          ),

        ],
      ),
    );
  }
}


class ShowCertificate extends StatelessWidget {
  const ShowCertificate({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 3
      ),
      child:

      ///* futureImplement: ensure a navigation function is
      /// specified to 'Certificate' page..

      /// 'Add Card' button
      FullWidthBlueThemedButtonCustomizable(
        buttonText: 'Show Certificate',
        textSize: 13,
        heightToApplyToButton: 35,
        marginTopToApplyToButton: 16,
        widthToApplyToButton: double.infinity,

      ),
    );
  }
}