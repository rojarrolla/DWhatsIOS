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

### Freemium, trial y Premium

Modelo de uso unificado (OCR, pegar del portapapeles y abrir chat / número tecleado):

| Estado | Límite |
|--------|--------|
| **Trial** (primeros 15 días) | Usos ilimitados |
| **Post-trial sin Premium** | Máximo **5 usos/mes** compartidos entre OCR, clipboard y abrir chat |
| **Premium** | Ilimitado |

Implementado en PR [#1](https://github.com/rojarrolla/DWhatsIOS/pull/1) (`cursor/freemium-usage-model-034b`).

## Marca e icono de la app

Color de marca: **amarillo Mercado Libre `#FFE600`** (asset `BrandGreen` / `AccentColor`; ya no se usa el verde WhatsApp `#25D366`). Texto y logo en **negro** para contraste en splash, UI e icono.

Para sustituir el icono por defecto:

- **Tamaño:** 1024×1024 px, PNG, sRGB.
- **Contenido:** Fondo amarillo Mercado Libre (`#FFE600`) con el texto **"D!"** y **"Whats"** en negro, centrado (como el splash). Diseñar en cuadrado; iOS aplica la máscara redondeada.
- **Dónde:** En Xcode, `Assets.xcassets` → **AppIcon**; asignar la imagen 1024×1024.
- Especificaciones detalladas: `XCode-DWhats/DWhats/Resources/Assets.xcassets/AppIcon.appiconset/ICON_SPECS.md`.

Cambio de marca en PR [#2](https://github.com/rojarrolla/DWhatsIOS/pull/2) (`cursor/ml-yellow-brand-2df4`).

## Nota

No se crean ramas Git; `IOS/` es un directorio más del mismo repositorio.
