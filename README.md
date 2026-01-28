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

## Icono de la app

Para sustituir el icono por defecto:

- **Tamaño:** 1024×1024 px, PNG, sRGB.
- **Contenido:** Fondo verde (#25D366, BrandGreen) con el texto **"D!"** y **"Whats"** en blanco, centrado (como en el splash de Android). Diseñar en cuadrado; iOS aplica la máscara redondeada.
- **Dónde:** En Xcode, `Assets.xcassets` → **AppIcon**; asignar la imagen 1024×1024.
- Especificaciones detalladas: `XCode-DWhats/DWhats/Resources/Assets.xcassets/AppIcon.appiconset/ICON_SPECS.md`.

## Nota

No se crean ramas Git; `IOS/` es un directorio más del mismo repositorio.
