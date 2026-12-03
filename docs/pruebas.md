# Matriz Inicial de Pruebas - Freedom Knight

Esta matriz documenta los casos de prueba ejecutados sobre el proyecto para verificar estabilidad, comportamiento en casos límite y la integración de la nueva característica.

## Casos de Prueba

| ID | Caso de Prueba | Categoría | Dispositivo / Entorno | Pasos de Ejecución | Resultado Esperado | Resultado Real | Estado |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Movimiento y Ataque Principal | Flujo Principal | macOS / Godot 4.x | 1. Iniciar juego.<br>2. Presionar teclas A/D (movimiento).<br>3. Presionar botón de ataque. | El personaje se desplaza fluidamente y ejecuta la animación de ataque sin trabas. | Movimiento y ataque fluidos; animaciones sincronizadas con el hitbox. | **PASÓ** |
| **TC-02** | Entrada de Datos / Teclas No Asignadas | Datos Inválidos | macOS / Godot 4.x | 1. Iniciar juego.<br>2. Presionar teclas no mapeadas en InputMap (ej. J, K, L). | El motor ignora las entradas no registradas sin generar excepciones ni congelamientos. | No se generaron errores en consola; el juego responde solo a entradas válidas. | **PASÓ** |
| **TC-03** | Pausa y Reanudación de Escena | Recreación / Ciclo de Vida | macOS / Godot 4.x | 1. Durante la partida, presionar tecla de pausa (`MenuPausa.gd`).<br>2. Seleccionar Reanudar/Reiniciar. | El árbol de escenas detiene el procesamiento en pausa y se reanuda correctamente. | El árbol se congela adecuadamente y se recupera el control al despausar. | **PASÓ** |
| **TC-04** | Modo Solitario / Red No Disponible | Red y Conectividad | macOS / Godot 4.x | 1. Iniciar juego en modo local/arcade sin servidor multijugador activo. | El juego opera localmente omitiendo llamadas RPC sin crashear. | Funciona en solitario; `NetworkManager` maneja adecuadamente la ausencia de pares. | **PASÓ** |
| **TC-05** | Agotamiento de Vidas y Game Over | Estado Alterno / Feature | macOS / Godot 4.x | 1. Permitir que el caballero reciba daño continuo hasta perder todas sus vidas. | Se decrementan las vidas; al llegar a 0 vidas se activa el estado Game Over y se desactiva el control. | Se activa la pantalla de Game Over y se impide el movimiento del personaje. | **PASÓ** |

## Entrega 2 · Arcade solitario

Prueba de lógica ejecutada en macOS con Godot 4.6.3 headless sobre c09272b. [Registro de las 16 comprobaciones](evidencia/entrega-2/lancero-godot-4.6.3.txt). La consola también mostró una advertencia de ObjectDB al cerrar. Los casos manuales requieren completar dispositivo, versión, resultado observado y enlace a la captura después de ejecutarlos.

| Caso | Entorno / versión | Pasos | Resultado esperado | Resultado observado |
| --- | --- | --- | --- | --- |
| Inicio Normal y Difícil | macOS, c09272b | Abrir Solitario y empezar una partida con cada opción | Primer lancero correspondiente, mismo balance base | Pasó en ambos modos |
| Esquiva | macOS, c09272b | Apartar al jugador de la trayectoria durante el aviso | Salud intacta y veterano en recuperación | Pasó |
| Impacto | macOS, c09272b | Permanecer en la trayectoria | Un solo impacto y recuperación | Pasó |
| Persistencia y compatibilidad | macOS, c09272b | Guardar Difícil, recargar y cargar también datos sin la nueva clave | Difícil se conserva y la partida antigua usa Normal | Pasó |
| Combate táctil | Android físico, modelo/API pendientes | Elegir Difícil, esquivar con joystick, contraatacar y vencer al lancero | Franja visible, esquiva posible y oleadas posteriores activas | Pendiente |
| Instalación inicial | Android / Play, versión pendiente | Instalar desde el canal cerrado y abrir Arcade | Instalación y partida funcional | Pendiente |
| Actualización y conservación | Android / Play, versiones pendientes | Guardar en la primera versión, actualizar por Play sin desinstalar y cargar | Mismo paquete, versionCode superior y progreso conservado | Pendiente |
