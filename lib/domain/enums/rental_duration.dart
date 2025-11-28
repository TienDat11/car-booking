enum RentalDuration {
  halfDay('Nửa ngày', 0),
  oneDay('1 ngày', 1),
  twoDays('2 ngày', 2),
  threeDays('3 ngày', 3),
  fourDays('4 ngày', 4),
  fiveDays('5 ngày', 5),
  sixDays('6 ngày', 6),
  sevenDays('7 ngày', 7),
  eightDays('8 ngày', 8),
  nineDays('9 ngày', 9),
  tenDays('10 ngày', 10),
  elevenDays('11 ngày', 11),
  twelveDays('12 ngày', 12),
  thirteenDays('13 ngày', 13),
  fourteenDays('14 ngày', 14),
  fifteenDays('15 ngày', 15),
  sixteenDays('16 ngày', 16),
  seventeenDays('17 ngày', 17),
  eighteenDays('18 ngày', 18),
  nineteenDays('19 ngày', 19),
  twentyDays('20 ngày', 20),
  twentyOneDays('21 ngày', 21),
  twentyTwoDays('22 ngày', 22),
  twentyThreeDays('23 ngày', 23),
  twentyFourDays('24 ngày', 24),
  twentyFiveDays('25 ngày', 25),
  twentySixDays('26 ngày', 26),
  twentySevenDays('27 ngày', 27),
  twentyEightDays('28 ngày', 28),
  twentyNineDays('29 ngày', 29),
  thirtyDays('30 ngày', 30);

  final String title;
  final int value;

  const RentalDuration(this.title, this.value);

  static RentalDuration fromValue(String value) {
    return RentalDuration.values.firstWhere(
      (e) => e.title == value,
      orElse: () => RentalDuration.oneDay,
    );
  }
}
