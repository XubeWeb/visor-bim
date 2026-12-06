# Diseños compartidos (Supabase)

Mientras `nube.json` tenga `PEGA_AQUI...`, cada diseño se guarda solo en el navegador
de quien lo hace. Con estos cinco pasos pasan a verse desde cualquier móvil.

## 1. Crear el proyecto

En https://supabase.com → **New project**. Plan gratuito. Apunta la región más cercana
(Frankfurt) y espera el minuto que tarda en arrancar.

## 2. Crear la tabla

En el menú lateral, **SQL Editor** → pega esto y pulsa *Run*:

```sql
create table public.disenos (
  id     uuid primary key default gen_random_uuid(),
  nombre text not null,
  datos  jsonb not null,
  creado timestamptz not null default now()
);

alter table public.disenos enable row level security;

create policy "cualquiera puede ver"    on public.disenos for select using (true);
create policy "cualquiera puede crear"  on public.disenos for insert with check (true);
create policy "cualquiera puede borrar" on public.disenos for delete using (true);
```

## 3. Copiar las dos claves

**Project Settings → API**:

- *Project URL* → algo como `https://abcdefgh.supabase.co`
- *Project API keys → anon public* → una cadena larga que empieza por `eyJ...`

Esa clave `anon` es pública por diseño: va dentro de la web y cualquiera puede leerla.
Lo que protege los datos son las políticas del paso 2, no la clave.

## 4. Pegarlas en `nube.json`

```json
{
  "url": "https://abcdefgh.supabase.co",
  "clave": "eyJhbGciOi..."
}
```

Guarda, `git commit`, `git push`. En un minuto la web ya guarda en la nube.

## 5. Comprobar

Abre la web, amuebla algo, ponle nombre y pulsa Guardar. Debe decir
*"Guardado en la nube: lo ve cualquiera que abra la web"*. Ábrela en el móvil:
el diseño tiene que aparecer en la lista.

---

## Qué tener en cuenta

- **Cualquiera que abra la web puede borrar diseños**, también los de otros. Es el precio
  de no pedir contraseña. Si algún día molesta, se quita la política de `delete` y
  los diseños pasan a ser solo-añadir.
- El plan gratuito aguanta de sobra: cada diseño ocupa unos pocos kilobytes.
- Si la nube no responde, la web sigue funcionando y guarda en el dispositivo; lo avisa.
