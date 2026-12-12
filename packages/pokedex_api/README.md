# pokedex_api

Cliente de la [PokéAPI](https://pokeapi.co/) con Dio. Solo conoce la API, no el dominio: devuelve modelos de respuesta y
`pokedex_repository` los traduce a entidades.

## Qué resuelve

| Pieza              | Responsabilidad                                                                                                                     |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------|
| `PokeApiClient`    | `GET /pokemon?offset&limit` y `GET /pokemon/{id}/`. Solo lanza `PokeApiException`, nunca `DioException`.                            |
| `RetryInterceptor` | Reintenta GET ante timeout, error de conexión, 429 o 5xx, con espera exponencial (400 ms, 800 ms).                                  |
| `PokeApiException` | Excepción sellada: red, 404, servidor, formato o desconocida.                                                                       |
| Modelos            | Se parsean con *patterns* de Dart 3, sin generar código. Un JSON con otra forma lanza `PokeApiFormatException` y no un `TypeError`. |
| `PokeApiSprites`   | URL de la imagen a partir del id. Así el listado muestra miniaturas sin pedir el detalle de cada Pokémon.                           |

`PokeApiClient.create(interceptors: [...])` recibe interceptores extra, como un `LogInterceptor` en debug. No agrega
headers propios, porque en web cada uno sumaría un preflight CORS por request.

## Tests

```sh
very_good dart test --min-coverage 100
```
