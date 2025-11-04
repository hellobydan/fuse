String truncateText({
    /// the text
    required String text,
    /// Number of characters that's displayed by the LogoAndTextPairWidget when
    /// max 'textContentsWidth' has been set
    required int lengthOfTextDisplayedByLogoAndTextPairWidget,
  }){


  print('lengthOfTextDisplayedByLogoAndTextPairWidget: '
      '$lengthOfTextDisplayedByLogoAndTextPairWidget'
  );

  print('lengthOfText: '
      '${text.length}'
  );

  String textToReturn = text;

  /// length's hard coded to 19 as that's the number of character that can be
  /// accommodated by the LogoAndTextWidget when used in the 'Unlocked Perk' and
  /// 'Charity Profile Two' page..
  if (text.length > lengthOfTextDisplayedByLogoAndTextPairWidget){

    print('here');

    /// shortening text to fit the max number of characters that can be
    /// displayed by the LogoAndTextPairWidget..
    String textToTruncate = text.substring(
        0, lengthOfTextDisplayedByLogoAndTextPairWidget
    );

    print('lengthOfTextToBeTruncated: ${textToTruncate.length}');

    // print('textToTruncate: $textToTruncate');

    /// splitting text to truncate (i.e shorted text)..
    List splitText = textToTruncate.split('');

    /// index to start displaying ellipsis from..
    int indexToStartDisplayingEllipsisFrom =
        lengthOfTextDisplayedByLogoAndTextPairWidget - 3;

    /// index to stop displaying ellipsis at..
    int indexToStopDisplayingEllipsisAt =
        lengthOfTextDisplayedByLogoAndTextPairWidget;

    /// replace the last three characters with ellipsis..
    splitText.replaceRange(
        indexToStartDisplayingEllipsisFrom,
        indexToStopDisplayingEllipsisAt,
        <String>['.','.','.']
    );

    textToReturn = splitText.getRange(
        0, lengthOfTextDisplayedByLogoAndTextPairWidget
    ).join();
  }

  return textToReturn;

}