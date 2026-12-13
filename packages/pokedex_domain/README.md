# pokedex_domain

Domain layer of the Pokédex. Pure Dart: it depends on neither Flutter, Dio nor Drift, and every other layer depends on
it.

| Folder          | Contents                                        |
|-----------------|-------------------------------------------------|
| `either/`       | Sealed `Either<L, R>`, with `Left` and `Right`  |
| `failures/`     | Sealed `Failure`: the errors the app can handle |
| `entities/`     | Immutable entities, compared by value           |
| `repositories/` | Contracts that `pokedex_repository` implements  |

## Tests

```sh
very_good dart test --coverage --min-coverage 100
```
