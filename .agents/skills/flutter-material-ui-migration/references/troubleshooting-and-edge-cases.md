# Casos borde en la migración a `material_ui` / `cupertino_ui`

## 1. Conflictos de tipos con paquetes de terceros
Cuando un paquete externo aún importa `package:flutter/material.dart` y expone clases como `ThemeData`, `ColorScheme`, `TextStyle` o controladores en su API pública:
- **Síntoma:** errores de compilación del tipo `The argument type 'ThemeData (from material_ui)' can't be assigned to the parameter type 'ThemeData (from flutter/material.dart)'`.
- **Acción:**
  1. Revisa `flutter pub outdated` para ver si el paquete ya publicó soporte para `material_ui`.
  2. Si no tiene soporte aún, mantén el archivo que consume directamente ese paquete con el import antiguo de forma aislada y documentada con `// ignore: deprecated_member_use` temporalmente, en lugar de propagar imports mixtos por toda la app.
  3. Usa `MaterialUiCompatibilityBridge` solo cuando necesites interoperar contextos/temas en el árbol de widgets, sabiendo que no convierte firmas de tipos estáticos en tiempo de compilación.

## 2. Imports mixtos en un mismo archivo
- Evita importar `package:flutter/material.dart` y `package:material_ui/material_ui.dart` juntos salvo en archivos puente estrictamente necesarios.
- Si ambos deben convivir en un archivo puente, usa alias explícitos (`import 'package:flutter/material.dart' as legacy_material;`) para evitar colisiones de nombres ambiguos (`ambiguous_import`).

## 3. Localización y `MaterialApp`
- Si la aplicación usa `flutter_localizations`, comprueba que los delegados registrados en `MaterialApp.localizationsDelegates` sean compatibles con `material_ui` y que no falten recursos localizados en tiempo de ejecución al abrir diálogos, `DatePicker` o `TimePicker`.

## 4. Código nuevo en el proyecto
- Todo widget, pantalla o tema nuevo debe importar directamente `package:material_ui/material_ui.dart` (o `package:flutter/widgets.dart` si es un componente agnóstico al sistema de diseño).