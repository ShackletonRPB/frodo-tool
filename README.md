# 🚀 Frodo Modular Tool

> **Herramienta modular para exportar/importar configuraciones de PingAM/PingIDM usando frodo-cli**

Una herramienta robusta y modular para gestionar configuraciones de ForgeRock Identity Platform (PingAM/PingIDM) mediante una interfaz simplificada que utiliza `frodo-cli` como motor de exportación e importación.

[![Bash](https://img.shields.io/badge/bash-4.0+-green.svg)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey.svg)]()

## 🎯 ¿Qué hace este proyecto?

Frodo Modular Tool simplifica la gestión de configuraciones de identidad digital proporcionando:

- **Exportación modular**: Exporta configuraciones específicas por funcionalidad (passkeys, JWT auth, global login, etc.)
- **Importación inteligente**: Importa configuraciones desde directorios de exportación con validación
- **Interfaz unificada**: CLI interactivo y modo comando para automatización
- **Gestión de conexiones**: Configuración y prueba simplificada de conexiones ForgeRock
- **Análisis de configuraciones**: Descripción detallada de journeys y componentes

## ✨ ¿Por qué es útil?

### Características principales

🔧 **Arquitectura Modular**
- Código organizado en módulos especializados (`system/`, `interface/`, `data/`, `forgerock/`)
- Carga dinámica de módulos con validación
- Fácil extensión y mantenimiento

📊 **Gestión de Funcionalidades**
- Configuración declarativa en YAML (`functionalities.yaml`)
- Soporte para componentes AM e IDM
- Versionado de funcionalidades

🎛️ **Interfaz Flexible**
- Menú interactivo intuitivo
- CLI completo con opciones avanzadas
- Modo dry-run para simulación
- Modo verbose para debugging

🔐 **Gestión de Conexiones**
- Configuración asistida de conexiones frodo
- Pruebas de conectividad automáticas
- Manejo de múltiples entornos

### Beneficios clave

- **Reduce complejidad**: Abstrae la complejidad de frodo-cli con una interfaz simple
- **Aumenta productividad**: Automatiza tareas repetitivas de gestión de identidad
- **Mejora consistencia**: Estandariza procesos de exportación/importación
- **Facilita troubleshooting**: Logs detallados y validación de configuraciones

## 🚀 Cómo empezar

### Prerrequisitos

- **Bash 4.0+** (incluido en Windows Git Bash, WSL, Linux, macOS)
- **frodo-cli** (incluido como `bin/frodo.exe`)
- **jq** (opcional) - para agregar metadatos a archivos JSON exportados. El script funciona completamente sin él.
  - Windows: `choco install jq` o `scoop install jq`
  - Linux: `apt install jq` o `yum install jq`
  - macOS: `brew install jq`
- Acceso a entornos ForgeRock (PingAM/PingIDM)

### Instalación

1. **Clonar el repositorio**:
   ```bash
   git clone <repository-url>
   cd FRODO_TOOL
   ```

2. **Verificar la instalación**:
   ```bash
   bash frodo_modular.sh validate
   ```

3. **Configurar primera conexión**:
   ```bash
   bash frodo_modular.sh config-env
   ```

### Uso básico

#### Menú interactivo (recomendado para nuevos usuarios)

```bash
bash frodo_modular.sh
```

El menú interactivo te guiará a través de todas las opciones disponibles:
- 📤 Exportar funcionalidades
- 📥 Importar configuraciones  
- 🔍 Describir journeys
- ⚙️ Configurar conexiones frodo
- 🧪 Probar conexiones

#### Línea de comandos (ideal para automatización)

**Listar funcionalidades disponibles:**
```bash
bash frodo_modular.sh list
```

**Exportar una funcionalidad:**
```bash
# Exportación estática (configuración completa)
bash frodo_modular.sh export passkeysUSA ciamdev --static

# Exportación dinámica (configuración específica de cliente)
bash frodo_modular.sh export passkeysUSA ciamdev --dynamic --client cliente1
```

**Importar configuración:**
```bash
bash frodo_modular.sh import ./exports/passkeysUSA/static/backup_20231103 ciamdev
```

**Describir journeys:**
```bash
bash frodo_modular.sh describe passkeysUSA ciamdev
```

**Gestión de conexiones:**
```bash
# Listar conexiones configuradas
bash frodo_modular.sh list-connections

# Probar conexión
bash frodo_modular.sh test-conn
```

### Opciones avanzadas

**Modo verbose (información detallada):**
```bash
bash frodo_modular.sh -v export passkeysUSA ciamdev --static
```

**Modo dry-run (simulación sin cambios):**
```bash
bash frodo_modular.sh --dry-run export passkeysUSA ciamdev --static
```

## 📖 Estructura del proyecto

```
FRODO_TOOL/
├── frodo_modular.sh          # Script principal
├── functionalities.yaml     # Configuración de funcionalidades
├── bin/
│   └── frodo.exe            # Binario frodo-cli
├── lib/                     # Módulos del sistema
│   ├── system/              # Módulos del sistema
│   │   ├── config.sh        # Configuración central
│   │   ├── loader.sh        # Cargador de módulos
│   │   ├── logging.sh       # Sistema de logs
│   │   ├── utils.sh         # Utilidades generales
│   │   └── validation.sh    # Validaciones del sistema
│   ├── interface/           # Interfaz de usuario
│   │   ├── cli.sh           # Interfaz de línea de comandos
│   │   └── ui.sh            # Interfaz de usuario interactiva
│   ├── data/                # Manejo de datos
│   │   └── parsing.sh       # Parsing de YAML y configuraciones
│   └── forgerock/           # Módulos específicos de ForgeRock
│       ├── frodo.sh         # Interfaz con frodo-cli
│       ├── export.sh        # Lógica de exportación
│       ├── import.sh        # Lógica de importación
│       └── analysis.sh      # Análisis de configuraciones
└── exports/                 # Directorio de exportaciones
    └── [funcionalidad]/
        ├── static/          # Exportaciones estáticas
        └── dynamic/         # Exportaciones dinámicas
```

## 🔧 Configuración

### Funcionalidades (`functionalities.yaml`)

Define las funcionalidades disponibles y sus componentes:

```yaml
funcionalidades:
  passkeysUSA:
    nombre: "Passkeys USA"
    descripcion: "Configuración de passkeys/FIDO para entorno USA"
    version: "1.0"
    componentes:
      am:
        journeys:
          - "CIdPUSAPassKeysOnboarding"
          - "CIdPUSALoginPassKeys"
        scripts:
          - "CIdPGetHeaderKidInfo_V-1-0-4"
          # ... más scripts
      idm:
        - "endpoint/passkeyUsa"
        - "managed"
```

### Conexiones ForgeRock

Las conexiones se configuran usando `frodo conn save` y se almacenan en el perfil de frodo-cli. El tool identifica conexiones usando substrings únicos del hostname.

### Estructura de módulos

- `lib/system/`: Módulos base del sistema (config, logging, validation, etc.)
- `lib/interface/`: Interfaces de usuario (CLI, UI interactiva)
- `lib/data/`: Manejo de datos (parsing YAML, validaciones)
- `lib/forgerock/`: Específicos de ForgeRock (frodo-cli, export/import)

## 🆘 Dónde obtener ayuda

### Documentación

- **Ayuda integrada**: `bash frodo_modular.sh help`
- **Validación del sistema**: `bash frodo_modular.sh validate`
- **Logs detallados**: Usar la opción `-v, --verbose`

### Recursos adicionales

- [Documentación de frodo-cli](https://github.com/rockcarver/frodo-cli)
- [ForgeRock Identity Platform](https://www.forgerock.com/)
- [PingIdentity Documentation](https://docs.pingidentity.com/)

### Solución de problemas comunes

**Error: "Binario frodo no encontrado"**
```bash
# Verificar que frodo.exe esté en bin/
ls -la bin/frodo.exe
bash frodo_modular.sh validate
```

**Error: "No hay conexiones configuradas"**
```bash
# Configurar nueva conexión
bash frodo_modular.sh config-env
```

**Error: "Funcionalidad no encontrada"**
```bash
# Listar funcionalidades disponibles
bash frodo_modular.sh list
```

---

**🎯 ¿Listo para empezar?** Ejecuta `bash frodo_modular.sh` para acceder al menú interactivo y comenzar a gestionar tus configuraciones de identidad digital.