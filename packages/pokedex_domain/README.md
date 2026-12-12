# pokedex_domain

Capa de dominio de la Pokédex. Dart puro: no depende de Flutter, Dio ni Drift, y el resto de capas dependen de ella.

| Carpeta         | Contenido                                              |
|-----------------|--------------------------------------------------------|
| `either/`       | `Either<L, R>` sellado, con `Left` y `Right`           |
| `failures/`     | `Failure` sellado: los errores que la app sabe manejar |
| `entities/`     | Entidades inmutables, comparables por valor            |
| `repositories/` | Contratos que implementa `pokedex_repository`          |

## Tests

```sh
very_good dart test --coverage --min-coverage 100
```
