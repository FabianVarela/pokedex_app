# pokedex_api

[PokéAPI](https://pokeapi.co/) client built on Dio. It only knows the API, not the domain: it returns response models
and `pokedex_repository` maps them to entities.

## What it does

| Piece              | Responsibility                                                                                                                 |
|--------------------|--------------------------------------------------------------------------------------------------------------------------------|
| `PokeApiClient`    | `GET /pokemon?offset&limit` and `GET /pokemon/{id}/`. It only throws `PokeApiException`, never `DioException`.                 |
| `RetryInterceptor` | Retries a GET after a timeout, a connection error, a 429 or a 5xx, with exponential backoff (400 ms, 800 ms).                  |
| `PokeApiException` | Sealed exception: network, 404, server, format or unknown.                                                                     |
| Models             | Parsed with Dart 3 patterns, with no generated code. JSON of another shape throws `PokeApiFormatException`, not a `TypeError`. |
| `PokeApiSprites`   | The image URL built from the id, so the list shows thumbnails without requesting the detail of each Pokémon.                   |

`PokeApiClient.create(interceptors: [...])` takes extra interceptors, such as a `LogInterceptor` in debug. It adds no
headers of its own, because on the web each one would add a CORS preflight to every request.

## Tests

```sh
very_good dart test --min-coverage 100
```
