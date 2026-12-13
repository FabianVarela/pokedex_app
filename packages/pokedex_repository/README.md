# pokedex_repository

Implements the contracts of `pokedex_domain` by joining `pokedex_api` and `pokedex_storage`. It is the only layer that
knows all three. The cubits depend on the contracts, not on this implementation.

| Class                      | Contract              |
|----------------------------|-----------------------|
| `CachedPokemonRepository`  | `PokemonRepository`   |
| `LocalFavoritesRepository` | `FavoritesRepository` |

## Cache strategy

`getPage` and `getDetail` show what is stored first and refresh it afterwards (*stale-while-revalidate*):

1. If something is stored, they emit it at once.
2. If nothing is stored, if it expired (page: 1 day, detail: 7 days) or if `forceRefresh` was asked, they call the API,
   store the answer and emit it.
3. If the API fails, they emit a `Left` with the `Failure`. The UI keeps what it already showed in step 1.

| Case                        | Events                                 |
|-----------------------------|----------------------------------------|
| Stored and fresh            | `Right(local)`                         |
| Stored and expired          | `Right(local)`, `Right(remote)`        |
| Stored, expired and offline | `Right(local)`, `Left(NetworkFailure)` |
| Not stored                  | `Right(remote)`                        |
| Not stored and offline      | `Left(NetworkFailure)`                 |

- **Conflicts:** the remote data always wins and replaces what is stored. The API is read-only, so there are no local
  writes to reconcile.
- **Storage as best effort:** if the database cannot be read or written, or takes longer than 3 seconds, the data
  comes from the API alone. A broken cache never leaves the app without data.
- **Mapping:** decimeters and hectograms become meters and kilograms. Unknown types become `PokemonType.unknown` and
  unknown stats are dropped, so a change in the API does not break the app.

## Tests

```sh
very_good test --min-coverage 100
```
