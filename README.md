# DWhats! para iOS

Este directorio alberga el desarrollo de **DWhats!** para iOS (Swift, SwiftUI). La app Android permanece en la raíz del repositorio.

## Requisitos (entorno fijo)

- **Xcode 14.2**
- **macOS Monterey** (no se puede subir de versión)
- **Swift 5.7**
- **iOS 15** como deployment target mínimo (compatible con Xcode 14.2)

El desarrollo y la compilación deben realizarse únicamente con **Xcode 14.2** en **macOS Monterey**. No se usarán APIs ni SDK de iOS 17+ ni de Xcode 15+.

## Estructura del proyecto

| Elemento           | Descripción                                      |
|--------------------|--------------------------------------------------|
| `README.md`        | Este archivo                                     |
| `PLAN.md`          | Plan de desarrollo detallado                      |
| `CHANGELOG.md`     | Historial de cambios por versión                  |
| `XCode-DWhats/`    | Proyecto Xcode, fuentes Swift, Assets             |

## Cómo empezar

1. Seguir las fases descritas en [PLAN.md](PLAN.md).
2. Abrir `XCode-DWhats/DWhats.xcodeproj` en Xcode 14.2.

## Funcionalidades actuales

- Pantalla principal: número, país, plantilla opcional, abrir chat WhatsApp.
- **Plantillas:** crear, editar, eliminar y guardar (menú hamburguesa → Plantillas).
- Historial de números, escáner OCR, suscripción Premium, ajustes (tema, idioma).
- Acerca de: descripción, contacto (correo con enlace mailto) y desarrollador.

## Icono de la app

Para sustituir el icono por defecto:

- **Tamaño:** 1024×1024 px, PNG, sRGB.
- **Contenido:** Fondo amarillo Mercado Libre (#FFE600, BrandGreen) con el texto **"D!"** y **"Whats"** en negro, centrado (como el splash). Diseñar en cuadrado; iOS aplica la máscara redondeada.
- **Dónde:** En Xcode, `Assets.xcassets` → **AppIcon**; asignar la imagen 1024×1024.
- Especificaciones detalladas: `XCode-DWhats/DWhats/Resources/Assets.xcassets/AppIcon.appiconset/ICON_SPECS.md`.

## Nota

No se crean ramas Git; `IOS/` es un directorio más del mismo repositorio.
