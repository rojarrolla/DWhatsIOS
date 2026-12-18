# Changelog

Todos los cambios notables del proyecto DWhats! para iOS se documentan aquí.

---

## [Unreleased]

### Cambiado

- **Color de marca:** `BrandGreen` / `AccentColor` pasan de verde WhatsApp (`#25D366`) a amarillo Mercado Libre (`#FFE600`); `CardGreen` con tinte cálido coherente.
- Splash, barra de navegación, botón Abrir chat e icono AppIcon 1024×1024 usan el amarillo ML; texto/logo en negro para contraste.
- Actualizados `ICON_SPECS.md` y README del icono.

### Añadido

- **Freemium unificado** (`OcrUsageManager`): trial de 15 días con usos ilimitados; post-trial sin Premium, máximo 5 usos/mes compartidos entre OCR, pegar del portapapeles y abrir chat (número tecleado); Premium = ilimitado vía `SubscriptionService`.
- Botón **pegar del portapapeles** en la pantalla principal; alerta de upgrade coherente (Ir a Premium) al agotar el cupo.
- Cadenas es/en: `usage_limit_reached`, `trial_days_remaining`, `paste_from_clipboard`, `clipboard_empty`, `clipboard_no_number`.
- **Plantillas:** flujo completo de gestión con archivos separados:
  - `TemplateFormView.swift`: formulario compartido (nombre, mensaje) y botón Guardar.
  - `TemplateCreateView.swift`: creación de plantilla.
  - `TemplateEditView.swift`: edición de plantilla y botón Eliminar con confirmación.
  - `TemplateDeleteView.swift`: hoja de confirmación para eliminar plantilla.
- Eliminación de plantilla desde: pantalla de edición, menú contextual (mantener pulsado) y deslizar a la izquierda en la lista.
- **Acerca de:** correo de contacto `contacto@cobanetworks.com` con enlace `mailto:` para abrir la app de correo.
- Cadenas de localización para plantillas y contacto (en / es): `save_template`, `edit_template`, `delete_template`, `delete_template_confirm`, `about_contact`, `about_contact_email`.

### Corregido

- Navegación desde el menú hamburguesa: al elegir Plantillas, Historial, Escáner o Suscripción no se abría la pantalla. Sustituidos `NavigationLink` dentro de `Menu` por navegación programática con `NavigationLink(isActive:)` y botones que activan el destino.

---

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.0.0/).
