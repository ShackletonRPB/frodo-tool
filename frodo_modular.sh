#!/bin/bash

# Frodo Modular Tool - Exportador de configuraciones PingAM/PingIDM usando frodo-cli

set -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERBOSE=false
DRY_RUN=false

# Cargar el módulo de carga primero
source "${SCRIPT_DIR}/lib/system/loader.sh" || {
    echo "❌ Error: No se pudo cargar el módulo de carga"
    exit 1
}

# Las funciones show_help() y process_arguments() ahora están disponibles
# a través del módulo lib/interface/cli.sh cargado automáticamente

main() {
    echo "📦 Cargando módulos..."
    load_modules
    
    [[ "$VERBOSE" == "true" ]] && show_script_info
    
    if [[ $# -eq 0 ]]; then
        interactive_menu
    else
        process_arguments "$@"
    fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi