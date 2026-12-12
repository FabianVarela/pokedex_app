# pokedex_repository

Implementa los contratos de `pokedex_domain` uniendo `pokedex_api` y `pokedex_storage`. Es la única capa que conoce las
tres. Los cubits dependen de los contratos y no de esta implementación.

| Clase                      | Contrato              |
|----------------------------|-----------------------|
| `CachedPokemonRepository`  | `PokemonRepository`   |
| `LocalFavoritesRepository` | `FavoritesRepository` |

## Estrategia de caché

`getPage` y `getDetail` primero muestran lo guardado y después refrescan (*stale-while-revalidate*):

1. Si hay algo guardado, lo emiten de inmediato.
2. Si no hay nada guardado, si expiró (página: 1 día, detalle: 7 días) o si se pidió `forceRefresh`, consultan la API,
   guardan la respuesta y la emiten.
3. Si la API falla, emiten un `Left` con el `Failure`. La UI conserva lo que ya había mostrado en el paso 1.

| Caso                         | Eventos                                |
|------------------------------|----------------------------------------|
| Guardado y fresco            | `Right(local)`                         |
| Guardado y expirado          | `Right(local)`, `Right(remoto)`        |
| Guardado, expirado y sin red | `Right(local)`, `Left(NetworkFailure)` |
| Sin guardar                  | `Right(remoto)`                        |
| Sin guardar y sin red        | `Left(NetworkFailure)`                 |

- **Conflictos:** el dato remoto siempre gana y reemplaza al guardado. Es una API de solo lectura, así que no hay
  escrituras locales que reconciliar.
- **Storage como best effort:** si la base no se puede leer o escribir, los datos llegan solo desde la API. Una caché
  rota no deja la app sin datos.
- **Mapeo:** convierte decímetros y hectogramos a metros y kilogramos. Los tipos desconocidos quedan como
  `PokemonType.unknown` y los stats desconocidos se descartan, así un cambio en la API no rompe la app.

## Tests

```sh
very_good test --min-coverage 100
```
