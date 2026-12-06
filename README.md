# Visor BIM — prototipo

Visor web de modelos BIM. Carga un **IFC** exportado desde Revit directamente en el navegador
(nada se sube a ningún servidor) y permite amueblarlo y medirlo.

**Demo:** https://xubeweb.github.io/visor-bim/

## Qué hace

- **Carga IFC** en el navegador con `web-ifc` (WASM). Conserva categorías, niveles y propiedades.
- **Modo muros bajos** (como Los Sims): los muros se recortan a 15 cm y los techos se esconden,
  mientras muebles, suelos y escaleras se ven enteros. Interruptor sí/no y altura ajustable.
- **Catálogo de muebles** paramétricos, incluidos genéricos (bloque, panel, tablero, cajón, cilindro)
  pensados para estirarlos hasta la pieza que necesites.
- **Medidas editables**: ancho, fondo y alto del elemento seleccionado, en metros,
  con flechas de 5 en 5 cm.
- **Color** del mueble: 24 tonos de mobiliario, cualquier color libre, y pintado
  pieza a pieza dentro del mismo mueble.
- **Cocina a medida**: módulos bajos (cajones, puertas, fregadero), altos que se
  cuelgan solos a 1,45 m, placa, campana y nevera.
- **Muebles del plano**: se pueden apagar para amueblar la vivienda desde cero.
- **Candado** por elemento: lo que viene del IFC nace fijo; ábrelo para mover o estirar.
- **Diseños guardados** en el navegador, con exportar/importar a JSON.
- **Estilos de vista**: maqueta suave, realista, blanco, rayos X, cómic.
- **Colorear por** categoría IFC, nivel, material o uniforme.
- **Filtros** por categoría y por planta, y corte en altura.
- **Medición en vivo**: cotas del elemento seleccionado, distancias libres a los muros
  y áreas por zona (`IfcSpace`, o forjados si no las hay).
- **Catálogo de mobiliario** integrado (20 piezas paramétricas, medidas reales) y
  carga de muebles propios en `.glb` / `.gltf`.
- **Mover y girar** elementos con gizmo, con imán a muros a menos de 10 cm.

## Cambiar el modelo

Desde PowerShell, en la carpeta del repo:

```powershell
.\cambiar-modelo.ps1 "C:\ruta\MiCasa.ifc"
```

Copia el IFC a `modelo/`, actualiza `modelo/modelos.json`, hace commit y publica.
Opciones: `-Nombre "Como se ve en el desplegable"`, `-Anadir` para tener varios modelos
en el selector, `-SinPublicar` para no tocar GitHub.

El primero de `modelos.json` es el que se abre al entrar. El desplegable del panel permite
cambiar entre ellos. `?ifc=ruta.ifc` abre uno cualquiera y `?ifc=no` arranca con la maqueta
de prueba. Arrastrar un `.ifc` sobre la ventana sigue funcionando: se lee en tu navegador.

## Uso

Es un único `index.html` sin build. Ábrelo desde cualquier servidor estático:

```
python -m http.server 5178
```

## Atajos

| Tecla | Acción |
|---|---|
| Clic / doble clic | seleccionar / encuadrar |
| G / R | mover / girar |
| H / Alt+H | ocultar / mostrar todo |
| Supr | borrar mueble |
| Esc | soltar selección |

## Limitaciones conocidas

- Las cotas y áreas se calculan sobre la caja envolvente: una sala en L da el rectángulo que la contiene.
- Modelos IFC muy grandes (>80 MB) pueden ir justos de memoria.
