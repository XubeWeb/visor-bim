# Visor BIM — prototipo

Visor web de modelos BIM. Carga un **IFC** exportado desde Revit directamente en el navegador
(nada se sube a ningún servidor) y permite amueblarlo y medirlo.

**Demo:** https://xubeweb.github.io/visor-bim/

## Qué hace

- **Carga IFC** en el navegador con `web-ifc` (WASM). Conserva categorías, niveles y propiedades.
- **Estilos de vista**: maqueta suave, realista, blanco, rayos X, cómic.
- **Colorear por** categoría IFC, nivel, material o uniforme.
- **Filtros** por categoría y por planta, y corte en altura.
- **Medición en vivo**: cotas del elemento seleccionado, distancias libres a los muros
  y áreas por zona (`IfcSpace`, o forjados si no las hay).
- **Catálogo de mobiliario** integrado (20 piezas paramétricas, medidas reales) y
  carga de muebles propios en `.glb` / `.gltf`.
- **Mover y girar** elementos con gizmo, con imán a muros a menos de 10 cm.

## Modelo de ejemplo

Al abrir la web se carga `modelo/Moradilla.ifc` (vivienda exportada desde Revit 2026, IFC2X3).
Para abrir otro: `?ifc=ruta/al/modelo.ifc`. Para arrancar vacío con la maqueta de prueba: `?ifc=no`.
También puedes arrastrar cualquier `.ifc` sobre la ventana; se lee en tu navegador, no se sube a ningún sitio.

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
