# DWhats! para iOS

Este directorio alberga el desarrollo de **DWhats!** para iOS (Swift, SwiftUI). La app Android permanece en la raíz del repositorio.

## Requisitos (entorno fijo)

- **Xcode 14.2**
- **macOS Monterey** (no se puede subir de versión)
- **Swift 5.7**
- **iOS 15** como deployment target mínimo (compatible con Xcode 14.2)

El desarrollo y la compilación deben realizarse únicamente con **Xcode 14.2** en **macOS Monterey**. No se usarán APIs ni SDK de iOS 17+ ni de Xcode 15+.

## Estructura prevista

| Elemento        | Descripción                                    |
|-----------------|------------------------------------------------|
| `README.md`     | Este archivo                                   |
| `PLAN.md`       | Plan de desarrollo detallado                    |
| `DWhats-iOS/`   | (futuro) Proyecto Xcode, fuentes Swift, Assets |

## Cómo empezar

1. Seguir las fases descritas en [PLAN.md](PLAN.md).
2. Cuando exista el proyecto, abrir `DWhats-iOS/DWhats.xcodeproj` en Xcode.

## Nota

No se crean ramas Git; `IOS/` es un directorio más del mismo repositorio.
