# Changelog

Todos los cambios notables del proyecto DWhats! para iOS se documentan aquí.

---

## [Unreleased]

### Añadido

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
