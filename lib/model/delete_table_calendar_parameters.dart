class TableCalendarParameters{

  /// option to transactions filters and their configurations..
  static Map filterOptions ={};

  static DateTime now = DateTime.now();

  /// LAST WEEK info
  /// last week's saturday's date
  static DateTime? lastSaturday;
  /// last week's first day (should be a Sunday)
  static DateTime? startOfLastWeek;

  /// last weeks's last day (i.e the end of last week's saturday)
  static DateTime? endOfLastWeek;

  /// LAST 14 DAYS
  static DateTime? fourteenDaysAgo;

  /// THIS MONTH
  static DateTime? beginningOfThisMonth;

  /// LAST  MONTH
  static DateTime? endOfLastMonth;
  static DateTime? beginningOfLastMonth;

  /// 90 DAYS
  static DateTime? ninetyDaysAgo;

  /// OTHER CALENDAR WIDGET VARIABLES
  /// focused day..
  static DateTime focusedDay = DateTime.now();

  /// (first) selected day or range Start Day Value..
  static DateTime? firstSelectedDay;

  /// (second) selected day or range End Day Value..
  static DateTime? secondSelectedDay;

  /// bool to identify whether a first or second day has been selected..
  /// This helps with identifying whether the selected day is a stand alone
  /// day, a 'firstSelectedDay' (i.e a range Start Day Value), or a
  /// 'secondSelectedDay' (i.e a range End Day Value)
  static bool isFirstDaySelected = false; // initial value is false to state that no value has been selected yet..

  /// bool to identify whether or not secondSelectedDay has previously been set
  static bool hasSetSecondSelectedDay = false;


}