# LED Blink - NUCLEO-L476RG en Ensamblador

## Descripción
Este proyecto implementa un código en **ensamblador ARM Thumb-2** que hace parpadear el LED LD2 (PB13) de la tarjeta NUCLEO-L476RG de manera intermitente.

## Estructura del Proyecto

```
platformio.ini      - Configuración del proyecto PlatformIO
device.ld          - Script del linker
src/
  └─ main.s        - Código principal en ensamblador
```

## Características del Código

- **Lenguaje**: ARM Thumb-2 Assembly
- **Procesador**: STM32L476RG (Cortex-M4)
- **LED**: LD2 conectado a PB13
- **Funcionamiento**: Enciende y apaga el LED con intervalos de tiempo

## Componentes Inicializados

1. **RCC (Reset and Clock Control)**
   - Habilita el reloj para GPIOB

2. **GPIO (General Purpose Input/Output)**
   - Configura PB13 como salida digital
   - Modo: Push-Pull
   - Velocidad: Baja
   - Sin pull-up/pull-down

## Algoritmo Principal

1. Inicializar los periféricos (RCC y GPIO)
2. Bucle infinito que:
   - Enciende el LED (escribe 1 en PB13)
   - Espera con delay
   - Apaga el LED (escribe 0 en PB13)
   - Espera con delay
   - Repite

## Compilación y Carga

### Con PlatformIO (VS Code):
```bash
# Compilar
platformio run

# Compilar y cargar en la tarjeta
platformio run --target upload

# Monitor serial (opcional)
platformio device monitor
```

### Con línea de comandos:
```bash
# Compilar
pio run

# Cargar
pio run --target upload
```

## Ajustes Posibles

- **Velocidad de parpadeo**: Modificar `DELAY_COUNT` en `src/main.s`
  - Valor mayor = parpadeo más lento
  - Valor menor = parpadeo más rápido

## Registros Utilizados

| Registro | Función |
|----------|---------|
| R0 | Dirección base de periféricos |
| R1 | Datos y máscaras |
| R2 | Contador de delay / datos temporales |
| LR | Registro de retorno (para funciones) |

## Notas Importantes

- Este código utiliza únicamente ensamblador ARM Thumb-2, sin dependencias de librerías C
- El delay es simple y sin considerar la frecuencia de reloj real
- Para aplicaciones reales, se recomienda usar timers y RTOS

## Recursos Útiles

- Datasheet STM32L476RG: https://www.st.com/
- Manual Técnico NUCLEO-L476RG
- ARM Cortex-M4 Technical Reference Manual
