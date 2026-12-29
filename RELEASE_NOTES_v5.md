# ToolboxBS 5.0.3

## Corrección de RAMMap

- La extracción usa el módulo de archivos del PowerShell que ejecuta la tarea, incluso si otra versión ya había cargado un módulo incompatible.
- La herramienta comprueba la firma de Microsoft y elige el ejecutable para x86, x64 o ARM64 en una carpeta temporal nueva.
- Vuelve a vaciar los working sets, la lista de espera y la memoria modificada, como en la 4.0, y muestra cuánto se liberó.
- Las tareas ya no heredan los módulos de PowerShell 7 cuando ToolboxBS se abre desde ahí. Eso impedía comprobar la firma de RAMMap.
- Un fallo de descarga, extracción, verificación o ejecución detiene la tarea y se refleja en el resumen. Cierra las sesiones anteriores y vuelve a abrir ToolboxBS para aplicar la corrección.

[Web](https://brandonsepulveda.github.io/ToolboxBSweb.html) · [Guía](https://brandonsepulveda.github.io/Documentacion.html)

## Windows

- El panel muestra ocho controles de salud y cuatro temas. El indicador necesita al menos cuatro controles disponibles.
- Busca por síntomas y revisa todas las tareas antes de ejecutarlas. El historial permite revisar acciones de reversión cuando existen.
- Exporta informes HTML para imprimir y diagnósticos JSON para abrir en la web.
- Crea skills locales combinando herramientas por identificador. La consulta de actualizaciones al iniciar es opcional.

## Navegador

El generador comparte 258 herramientas y 11 rutinas con la aplicación. Admite búsquedas por síntomas, perfiles, skills, temas, historial local de planes y revisión previa. Para aplicar tareas o consultar el estado real del equipo necesitas Windows.

## Ejecutar desde PowerShell

Abre **PowerShell como administrador**, pega este comando y pulsa Enter.

```powershell
irm https://brandonsepulveda.github.io/Tool | iex
```

El lanzador consulta la última versión de GitHub y compara el SHA-256 de ToolboxBS.ps1 con el publicado antes de ejecutarlo. Este comando ejecuta código remoto. Puedes [revisar el lanzador](https://github.com/BrandonSepulveda/BrandonSepulveda.github.io/blob/main/Tool) y [descargar el script](https://github.com/BrandonSepulveda/ToolboxBS/releases/latest/download/ToolboxBS.ps1) para inspeccionarlo. El script no tiene firma digital.
