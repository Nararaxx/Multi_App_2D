import 'package:base_2d3d_kit/models/user_model.dart';

class BetMultiplierUtils {
  static String getBetMultiplier({
    required dynamic activeSession,
    required UserAccountType? accountType,
  }) {
    if (accountType == null) return "--";

    final String? betTime = activeSession?.betTime;
    double? multiplier;

    switch (betTime) {
      case "NINE_THIRTY":
        multiplier = accountType.nineThirtyWinBetMultiplier;
        break;
      case "TWELVE_ZERO_ONE":
        multiplier = accountType.twelveZeroOneWinBetMultiplier;
        break;
      case "TWO":
        multiplier = accountType.twoWinBetMultiplier;
        break;
      case "FOUR_THIRTY":
        multiplier = accountType.fourThirtyWinBetMultiplier;
        break;
      case "TWELVE_ZERO_SIX":
        multiplier = accountType.twelveZeroSixWinBetMultiplier;
        break;
      default:
        multiplier = accountType.threeDWinBetMultiplier;
        break;
    }

    if (multiplier != null) {
      return multiplier % 1 == 0 
          ? multiplier.toInt().toString() 
          : multiplier.toString();
    }

    return "--";
  }
}