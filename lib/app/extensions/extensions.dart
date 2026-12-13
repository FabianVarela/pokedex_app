import 'package:pokedex_app/l10n/gen/app_localizations.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

/// What each [Failure] means to the user.
extension FailureX on Failure {
  String message(AppLocalizations l10n) {
    return switch (this) {
      NetworkFailure() => l10n.networkFailureMessage,
      NotFoundFailure() => l10n.notFoundFailureMessage,
      ServerFailure() => l10n.serverFailureMessage,
      CacheFailure() => l10n.cacheFailureMessage,
      UnexpectedFailure() => l10n.unexpectedFailureMessage,
    };
  }
}

/// The translated name of each [PokemonType].
extension PokemonTypeX on PokemonType {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .normal => l10n.typeNormal,
      .fighting => l10n.typeFighting,
      .flying => l10n.typeFlying,
      .poison => l10n.typePoison,
      .ground => l10n.typeGround,
      .rock => l10n.typeRock,
      .bug => l10n.typeBug,
      .ghost => l10n.typeGhost,
      .steel => l10n.typeSteel,
      .fire => l10n.typeFire,
      .water => l10n.typeWater,
      .grass => l10n.typeGrass,
      .electric => l10n.typeElectric,
      .psychic => l10n.typePsychic,
      .ice => l10n.typeIce,
      .dragon => l10n.typeDragon,
      .dark => l10n.typeDark,
      .fairy => l10n.typeFairy,
      .stellar => l10n.typeStellar,
      .unknown => l10n.typeUnknown,
    };
  }
}

/// The translated short label of each [PokemonStatKind].
extension PokemonStatKindX on PokemonStatKind {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .hp => l10n.statHp,
      .attack => l10n.statAttack,
      .defense => l10n.statDefense,
      .specialAttack => l10n.statSpecialAttack,
      .specialDefense => l10n.statSpecialDefense,
      .speed => l10n.statSpeed,
    };
  }
}
