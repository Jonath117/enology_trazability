---
name: flutter-material-ui-migration
description: Migrates Flutter applications and packages from deprecated package:flutter/material.dart and package:flutter/cupertino.dart imports to standalone package:material_ui/material_ui.dart and package:cupertino_ui/cupertino_ui.dart safely, preserving third-party compatibility, localization, and tests.
---

# Migración segura a `material_ui` y `cupertino_ui`

Usa esta skill siempre que aparezcan advertencias de deprecación en `package:flutter/material.dart` o `package:flutter/cupertino.dart` (Flutter 3.47+ / 3.50+), o cuando se inicie o actualice una app Flutter moderna.

## Principios operativos

1. **No migres archivos a mano uno por uno como primer paso:** usa las herramientas oficiales (`flutter pub add` y `dart fix`) para evitar ediciones parciales o inconsistentes.
2. **Aísla la migración de UI del resto de cambios:** no mezcles la migración de imports con refactors de arquitectura, gestión de estado o lógica de negocio.
3. **No fuerces casts entre tipos viejos y nuevos:** si un paquete externo aún expone tipos de `package:flutter/material.dart` o `cupertino.dart`, diagnostica compatibilidad antes de tocar widgets.

## Flujo de ejecución paso a paso

### Fase 1: Diagnóstico previo
1. Ejecuta `flutter --version` y revisa `pubspec.yaml` y `pubspec.lock`.
2. Ejecuta `flutter analyze` para capturar el estado base y listar todos los avisos `deprecated_member_use` relacionados con `material.dart` o `cupertino.dart`.
3. Identifica paquetes de terceros de UI en `pubspec.yaml` (navegación, calendarios, selectores, componentes visuales) que puedan depender aún de los tipos antiguos del SDK.

### Fase 2: Instalación y migración automatizada
1. Agrega el paquete standalone requerido:
   - Siempre que se use Material: `flutter pub add material_ui`
   - Solo si el proyecto importa explícitamente APIs de Cupertino: `flutter pub add cupertino_ui`
2. Aplica la herramienta automática de migración de Dart:
   ```bash
   dart fix --apply --code=migrate_design_widgets