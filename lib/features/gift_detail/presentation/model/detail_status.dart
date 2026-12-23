import 'package:fpdart/fpdart.dart';

sealed class DetailStatus {
  const DetailStatus();
}

final class DetailAvailable extends DetailStatus {
  const DetailAvailable();
}

final class DetailReservedByMe extends DetailStatus {
  const DetailReservedByMe(this.reservedAt);

  final Option<DateTime> reservedAt;
}

final class DetailReservedBy extends DetailStatus {
  const DetailReservedBy(this.name);

  final String name;
}

final class DetailBoughtByMe extends DetailStatus {
  const DetailBoughtByMe(this.reservedAt);

  final Option<DateTime> reservedAt;
}

final class DetailBoughtBy extends DetailStatus {
  const DetailBoughtBy(this.name);

  final String name;
}

final class DetailGiven extends DetailStatus {
  const DetailGiven();
}

final class DetailHidden extends DetailStatus {
  const DetailHidden();
}
