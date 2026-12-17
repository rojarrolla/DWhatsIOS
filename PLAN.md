# Plan de desarrollo: DWhats! para iOS

Plan para implementar DWhats! en Swift/SwiftUI, a partir de la app Android en la raíz del repositorio. Referencia: `../app/src/main/java/com/dwhats/app/`.

---

## 1. Resumen y alcance

- **Objetivo:** App iOS con las mismas funciones que DWhats! Android donde sea posible.
- **Stack:** Swift 5.7 (Xcode 14.2), SwiftUI, iOS 15 como deployment target mínimo. Todo el código debe compilar y ejecutarse con **Xcode 14.2** en **macOS Monterey**; no se usan APIs de iOS 17+ ni Swift 5.9+.

### Restricciones de entorno (fijas)

- **Xcode 14.2** y **macOS Monterey**; no se puede actualizar. Todo el código y el proyecto deben compilar en este entorno.
- **Swift 5.7** (incluido en Xcode 14.2). No usar sintaxis o APIs de Swift 5.9+.
- **Deployment target: iOS 15** como mínimo. No exigir iOS 17+.
- **Persistencia:** solo **Core Data**. SwiftData (iOS 17) no está disponible.
- **Navegación:** usar `NavigationView` para soportar iOS 15; `NavigationStack` es iOS 16+ y opcional solo si el target mínimo sube a 16.

---

## 2. Equivalencias Android vs iOS

| Android | iOS |
|---------|-----|
| Kotlin, Activities, XML | Swift, SwiftUI |
| Room | **Core Data** (SwiftData requiere iOS 17 / Xcode 15; no disponible) |
| Google Play Billing | StoreKit 2 |
| CameraX + ML Kit | AVFoundation + Vision (VNRecognizeTextRequest) |
| Intent + wa.me / whatsapp:// | `UIApplication.shared.open(URL)` con `wa.me` y `whatsapp://` |
| `PackageManager` (WhatsApp) | `canOpenURL` para `https://wa.me` / `whatsapp://` |
| `CallLog.Calls` (llamadas recientes) | **No existe en iOS** – función a eliminar en esta versión |
| `AccountManager` (cuentas) | **No portable** – eliminar selector de cuentas |
| `SharedPreferences` | `UserDefaults` o `@AppStorage` |

---

## 3. Fases de desarrollo

### Fase 1 – Proyecto base y pantalla principal
**Estado (código):** hecha.

- Crear proyecto Xcode en **Xcode 14.2** (SwiftUI, deployment target **iOS 15**).
- Pantalla principal: campo de número, selector de país (lista reutilizando lógica de `../app/.../CountryCodeUtils.kt`), botón “Abrir chat”.
- Utilidad `WhatsAppHelper`: construir `https://wa.me/{número}` y `whatsapp://send?phone=...`, `canOpenURL` + `open`. Declarar en `Info.plist` los schemes usados (`whatsapp`, `https` en `LSApplicationQueriesSchemes`).
- Lógica de validación de número (equivalente a `WhatsAppUtils.kt`: `cleanPhoneNumber`, `isValidPhoneNumber`, `formatPhoneNumber`).
- Splash simple con logo y versión.

### Fase 2 – Persistencia (historial y plantillas)
**Estado (código):** hecha.

- Modelo de datos: `PhoneNumber` (número, código país, fecha, fijado), `MessageTemplate` (nombre, mensaje). Equivalente a `AppDatabase.kt` y modelos en `data/model/`.
- Usar **Core Data**. Modelo `.xcdatamodeld` con entidades `PhoneNumber` y `MessageTemplate`. (SwiftData no está disponible en Xcode 14.2 / iOS 15–16.)
- Repositorios/capa de datos para historial y plantillas.

### Fase 3 – Pantallas secundarias
**Estado (código):** parcial — plantillas/i18n OK; historial sin borrar/fijar en UI; ajustes sin país por defecto ni borrar datos.

- **Historial:** lista de números recientes y fijados, borrar, fijar/desfijar (equivalente a `HistoryActivity`).
- **Plantillas:** CRUD de plantillas, selector en pantalla principal (equivalente a `TemplatesActivity`).
- **Ajustes:** tema, país por defecto, idioma (es/en), “Acerca de”, borrar datos (equivalente a `SettingsActivity`).
- **Idioma:** `Localizable.strings` (es, en) a partir de `../app/src/main/res/values/strings.xml` y `values-en/`.

### Fase 4 – OCR (escáner de números)
**Estado (código):** parcial — Vision/galería/permisos OK; cámara vía `UIImagePickerController` (no `AVCaptureSession`); límite = trial 7 días (no 5/mes).

- Cámara: **AVFoundation** (`AVCaptureSession`, `AVCapturePhotoOutput`). Sustituye `ScannerActivity.kt` (CameraX).
- Galería: **PHPickerViewController** (o `UIImagePickerController`).
- OCR: **Vision** (`VNRecognizeTextRequest`) con `CGImage`/`CVPixelBuffer`. Reutilizar la lógica de extracción de números (regex) de `ScannerActivity.extractPhoneNumbers` y validación.
- Permisos: `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` en `Info.plist`.
- Límite de uso (5 gratis/mes) y diálogo de upgrade: equivalente a `OcrUsageManager`, `UpgradeDialogFragment`.

### Fase 5 – Suscripciones (StoreKit 2)
**Estado (código):** hecha en código (`SubscriptionService` + `SubscriptionView`); productos ASC / Sandbox no verificables desde el repo.

- Productos en App Store Connect: `dwhats_premium_monthly`, `dwhats_premium_yearly` (o IDs alineados con el backend si aplica).
- Implementar capa de compras con **StoreKit 2** (`Product`, `Transaction`, `Subscription`). Sustituye `BillingManager`, `SubscriptionChecker`, `OfferManager`.
- `PremiumManager` en Swift: leer estado de suscripción desde StoreKit y desbloquear OCR ilimitado, historial completo, sin anuncios.

### Fase 6 – Pulido y cierre
**Estado (código):** parcial — Call Log/cuentas ausentes; assets mínimos; portapapeles solo helper sin UI; pruebas dispositivo/Sandbox pendientes.

- Assets: iconos y gráficos desde `../app/src/main/res/drawable/` y `mipmap/` a `Assets.xcassets`.
- Eliminar/ocultar en iOS: “Copiar desde llamadas recientes” (Call Log) y selector de cuentas (AccountManager).
- Portapapeles: `UIPasteboard` para pegar y copiar enlace; opción de “pegar” o detección al abrir si la API lo permite en iOS 15/16, sin depender de APIs de iOS 17+.
- Pruebas en dispositivo real (wa.me, whatsapp://) y en App Store Connect (Sandbox).

---

## 4. Estructura de carpetas sugerida (futuro proyecto Xcode)

```
IOS/
├── README.md
├── PLAN.md
└── DWhats-iOS/
    ├── DWhats.xcodeproj
    ├── DWhats/
    │   ├── DWhatsApp.swift
    │   ├── ContentView.swift          (Main)
    │   ├── Views/                     (Splash, History, Templates, Settings, Scanner, Subscription)
    │   ├── ViewModels/
    │   ├── Models/
    │   ├── Services/                  (WhatsAppHelper, OcrService, SubscriptionService)
    │   ├── Persistence/               (Core Data: .xcdatamodeld, NSManagedObjectContext)
    │   ├── Resources/
    │   │   ├── Assets.xcassets
    │   │   ├── Localizable.strings    (es, en)
    │   │   └── Info.plist
    │   └── Util/
    └── DWhatsTests/
```

---

## 5. Checklist de tareas

- [x] **Fase 1:** Proyecto Xcode, pantalla principal, WhatsAppHelper, splash
- [x] **Fase 2:** Modelos, persistencia Core Data, repositorios
- [ ] **Fase 3:** Historial, plantillas, ajustes, idiomas
  - Parcial: plantillas CRUD + selector e i18n (es/en) listos. Historial lista fijados/recientes pero sin UI de borrar ni fijar/desfijar (sí hay API en `PhoneNumberRepository`). Ajustes: tema/idioma/Acerca de OK; país por defecto no se usa en la pantalla principal; “borrar datos” es stub vacío.
- [ ] **Fase 4:** Cámara, galería, Vision OCR, límites y upgrade
  - Parcial: galería `PHPicker`, Vision OCR y permisos OK; upgrade sheet existe. Cámara usa `UIImagePickerController` (no `AVCaptureSession`). Límite implementado como trial 7 días, no 5 usos/mes.
- [x] **Fase 5:** StoreKit 2, productos, PremiumManager
  - Nota: capa en `SubscriptionService` (IDs monthly/yearly, purchase/restore, caché premium). Alta de productos en App Store Connect y prueba Sandbox quedan fuera del código / Fase 6.
- [ ] **Fase 6:** Assets, eliminación de Call Log/cuentas, portapapeles, pruebas
  - Parcial: Call Log y cuentas no están en iOS (OK). Assets: AppIcon + colores; splash es texto, sin port completo de drawables. `copyLinkToClipboard` existe pero no hay UI de pegar/copiar. Pruebas en dispositivo y Sandbox pendientes.
