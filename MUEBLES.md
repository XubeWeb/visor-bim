# Añadir muebles de verdad (.glb)

Los muebles del catálogo están hechos con cajas y cilindros: valen para hacerse
una idea, pero no son modelos reales. Para meter modelos buenos:

1. Descarga el mueble en **.glb** (un solo archivo). Fuentes con licencia CC0,
   es decir, de uso libre sin pedir permiso ni citar a nadie:
   - KayKit Furniture Bits — https://kaylousberg.itch.io/furniture-bits
   - Kenney — https://kenney.nl/assets
   - Poly Pizza — https://poly.pizza (mira la licencia de cada modelo: hay CC0 y CC-BY)
   - Poly Haven — https://polyhaven.com/models (todo CC0)
2. Déjalo en la carpeta `muebles/`.
3. Añádelo a `muebles/muebles.json`:

```json
[
  { "nombre": "Butaca naranja", "archivo": "butaca.glb", "room": "Salón", "alto": 0.78 },
  { "nombre": "Lámpara de pared", "archivo": "aplique.glb", "room": "Salón", "alto": 0.25, "montaje": 1.6 }
]
```

- `alto`: la altura real en metros. El visor escala el modelo a esa altura, lo
  centra y lo apoya en el suelo, así que da igual en qué unidades venga.
- `montaje`: solo para los que van colgados; es la altura del canto inferior.
- `room`: en qué grupo del catálogo aparece. Si pones uno nuevo, se crea solo.

4. `git commit` y `git push`. Aparecen en el catálogo sin tocar el código.

Un mueble así se comporta como los demás: imán al suelo, no atraviesa muros,
gira, se le cambian las medidas y se le cambia el color.

**Cuidado con el peso**: un .glb de más de 5 MB tarda en abrir en el móvil.
Busca versiones *low poly*; para esto sobra con 20.000 triángulos.
