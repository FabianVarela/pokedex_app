import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/app/audio/audio.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/widgets/locale_listener.dart';
import 'package:pokedex_app/features/pokemon_detail/cubit/cubit.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The detail of the Pokémon [id], which opens from the list or a link,
/// with its entry of the Pokédex in the language of the app.
class PokemonDetailPage extends StatelessWidget {
  const new({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final cubit = PokemonDetailCubit(
              repository: context.read<PokemonRepository>(),
              id: id,
            );

            unawaited(cubit.load());
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) => PokedexEntryCubit(
            repository: context.read<PokedexEntryRepository>(),
            id: id,
          ),
        ),
        BlocProvider(
          create: (context) => PokedexAudioCubit(
            voice: context.read<PokedexVoice>(),
            cryPlayer: context.read<CryPlayer>(),
          ),
        ),
      ],
      child: LocaleListener(
        listener: (context, locale) => unawaited(
          context.read<PokedexEntryCubit>().load(
            languageCode: locale.languageCode,
          ),
        ),
        child: PokemonDetailView(id: id),
      ),
    );
  }
}

class PokemonDetailView extends StatelessWidget {
  const new({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PokemonDetailCubit>().state;
    final entry = context.select<PokedexEntryCubit, PokedexEntry?>(
      (cubit) => cubit.state.entry,
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<FavoritesCubit, FavoritesState>(
          listenWhen: (_, current) => current.toggleFailure != null,
          listener: (context, _) {
            _showMessage(context, context.l10n.favoriteFailure);
          },
        ),
        BlocListener<PokedexAudioCubit, PokedexAudioState>(
          listenWhen: (_, current) => current.failure != null,
          listener: (context, state) {
            _showMessage(context, switch (state.failure!) {
              .cry => context.l10n.cryFailure,
              .voice => context.l10n.voiceUnavailable,
            });
          },
        ),
      ],
      child: state.detail == null
          ? PokemonLoadingOrFailure(id: id, state: state)
          : PokemonDetailContent(
              detail: state.detail!,
              entry: entry,
              isShowingStoredData: state.isShowingStoredData,
              onRefresh: () => _refresh(context),
            ),
    );
  }

  /// Asks the API again for the detail, and for the entry when it failed.
  Future<void> _refresh(BuildContext context) async {
    await Future.wait([
      context.read<PokemonDetailCubit>().refresh(),
      context.read<PokedexEntryCubit>().retry(),
    ]);
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

/// The detail while it loads or after it failed, titled with the number.
class PokemonLoadingOrFailure extends StatelessWidget {
  const new({required this.id, required this.state, super.key});

  final int id;
  final PokemonDetailState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !ListDetailScope.isTwoPaneOf(context),
        title: Text(PokedexFormat.number(id)),
      ),
      body: switch (state.status) {
        .failure => MessageView(
          title: context.l10n.detailFailureTitle,
          message: state.failure?.message(context.l10n),
          actionLabel: context.l10n.retryButton,
          onAction: context.read<PokemonDetailCubit>().load,
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
