# Entrega 2 · Freedom Knight

[Repositorio del equipo](https://github.com/EsaulTellez/Freedom-Knight) · [Matriz de pruebas](pruebas.md#entrega-2--arcade-solitario) · [Tablero de preparación](preparacion/tablero.md)

## Contribuciones

| Cambio | Issue del fork | PR | Autor | Revisión | CI | Merge |
| --- | --- | --- | --- | --- | --- | --- |
| Vidas y Game Over | [#1](https://github.com/EsaulTellez/Freedom-Knight/issues/1) | [#2](https://github.com/EsaulTellez/Freedom-Knight/pull/2) | EsaulTellez | Gera120312 aprobó | Sin evidencia registrada aquí | 5 oct 2026 UTC, ad2098b |
| Puntuación y récord | [#3](https://github.com/EsaulTellez/Freedom-Knight/issues/3) | [#4](https://github.com/EsaulTellez/Freedom-Knight/pull/4) | EsaulTellez | Por verificar | Por verificar | Abierto |
| Lancero veterano | [Borrador](preparacion/issue-lancero.md) | [Borrador en inglés](preparacion/pr-lancero.md) | EsaulTellez | Pendiente | 0 ejecuciones en la rama al prepararla | Pendiente |

### Abrir el PR del lancero

1. [Abrir la issue prellenada en el fork](https://github.com/EsaulTellez/Freedom-Knight/issues/new?title=Choose%20Normal%20or%20Hard%20lancer%20combat%20in%20solo%20Arcade&body=As%20a%20solo%20Arcade%20player%2C%20I%20want%20to%20choose%20the%20difficulty%20before%20a%20run%20and%20face%20a%20lancer%20immediately%20so%20I%20can%20learn%20how%20to%20dodge%20its%20charge.%0A%0A%23%23%20Acceptance%20criteria%0A%0A-%20Normal%20starts%20with%20the%20existing%20lancer.%20Hard%20starts%20with%20a%20veteran%20lancer.%0A-%20Both%20modes%20keep%20the%20player%27s%20guard%20and%20the%20same%20base%20difficulty%20for%20other%20enemies.%0A-%20The%20veteran%20marks%20its%20path%20before%20charging.%20Stepping%20sideways%20avoids%20damage.%20Standing%20in%20its%20path%20takes%20a%20single%20hit%2C%20followed%20by%20a%20recovery%20window.%0A-%20Reloading%20a%20Hard%20save%20preserves%20the%20choice.%20Saves%20without%20this%20setting%20use%20Normal.%0A%0A%23%23%20Verification%0A%0AStart%20each%20mode%20from%20Arcade%20%E2%86%92%20Solitario.%20In%20Hard%2C%20take%20the%20first%20charge%2C%20sidestep%20the%20second%20and%20counterattack%20during%20recovery.%20Record%20the%20device%2C%20version%20and%20observed%20result.) y asignarla al responsable en el tablero.
2. Comparar [el cambio contra el repositorio original](https://github.com/gabrielhuav/Freedom-Knight/compare/main...EsaulTellez:Freedom-Knight:feature/arcade-lancero-veterano). La base verificada es b67fd75 y el commit probado es c09272b.
3. Usar el borrador en inglés y sustituir el marcador por el número real. La referencia completa identifica la issue del fork desde el repositorio original. Un PR dirigido al propio fork puede usar `Closes #n`.
4. Registrar la URL, el resultado del CI y la revisión en este índice. Para integrar al original se requiere la aprobación del mantenedor para el commit final. Registrar la fecha y el SHA de merge cuando existan.

### Evidencia de la entrega

El registro de Godot está en [evidencia/entrega-2](evidencia/entrega-2/lancero-godot-4.6.3.txt). Faltan la demostración en Android y la evidencia de revisión e integración del lancero. Primera publicación, actualización por Google Play y etiqueta final `parcial-2`: pendientes de la etapa de distribución y de confirmar su alcance con el profesor.

### Uso de IA

Se utilizó Codex como apoyo para el selector de dificultad, el comportamiento del lancero, las comprobaciones automatizadas y la preparación de la documentación.
