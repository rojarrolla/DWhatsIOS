# Changelog

Todos los cambios notables del proyecto DWhats! para iOS se documentan aquí.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.0.0/).

---

## [Unreleased]

### Añadido

- **Freemium unificado** (PR [#1](https://github.com/rojarrolla/DWhatsIOS/pull/1), branch `cursor/freemium-usage-model-034b`):
  - Trial de **15 días** con usos ilimitados de OCR, pegar del portapapeles y abrir chat.
  - Post-trial **sin Premium:** máximo **5 usos/mes** compartidos entre esas tres acciones.
  - **Premium:** usos ilimitados vía `SubscriptionService`.
- Botón pegar del portapapeles en la pantalla principal; alerta de upgrade (Ir a Premium) al agotar el cupo.
- Cadenas es/en: `usage_limit_reached`, `trial_days_remaining`, `paste_from_clipboard`, `clipboard_empty`, `clipboard_no_number`.
- **Plantillas:** flujo completo de gestión con archivos separados:
  - `TemplateFormView.swift`: formulario compartido (nombre, mensaje) y botón Guardar.
  - `TemplateCreateView.swift`: creación de plantilla.
  - `TemplateEditView.swift`: edición de plantilla y botón Eliminar con confirmación.
  - `TemplateDeleteView.swift`: hoja de confirmación para eliminar plantilla.
- Eliminación de plantilla desde: pantalla de edición, menú contextual (mantener pulsado) y deslizar a la izquierda en la lista.
- **Acerca de:** correo de contacto `contacto@cobanetworks.com` con enlace `mailto:` para abrir la app de correo.
- Cadenas de localización para plantillas, contacto y freemium (en / es).

### Cambiado

- **Color de marca** (PR [#2](https://github.com/rojarrolla/DWhatsIOS/pull/2), branch `cursor/ml-yellow-brand-2df4`): de verde WhatsApp (`#25D366`) a amarillo Mercado Libre (`#FFE600`); `CardGreen` con tinte cálido coherente; texto/logo en negro.
- Splash, barra de navegación, botón Abrir chat e icono AppIcon 1024×1024 usan el amarillo ML.
- Documentación del icono en README e `ICON_SPECS.md` alineada con el nuevo color (PR [#3](https://github.com/rojarrolla/DWhatsIOS/pull/3)).

### Corregido

- Navegación desde el menú hamburguesa: al elegir Plantillas, Historial, Escáner o Suscripción no se abría la pantalla. Sustituidos `NavigationLink` dentro de `Menu` por navegación programática con `NavigationLink(isActive:)` y botones que activan el destino.
