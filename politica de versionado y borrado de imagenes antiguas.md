# Política de versionado y borrado de imágenes antiguas

## Versionado

- Cada imagen se publica con dos etiquetas: la versión semántica (`vMAYOR.MENOR.PARCHE`) y el hash corto del commit. En esta práctica, `v1.0.0` y `1e39541`.
- Una corrección se publica como versión nueva (`v1.0.1`); no se reescribe una etiqueta existente.
- `latest` no se usa en despliegues.
- Los despliegues referencian el hash del commit o el digest.

Las etiquetas se protegen activando la inmutabilidad en el repositorio:

```bash
aws ecr put-image-tag-mutability --repository-name mi-flask-app --image-tag-mutability IMMUTABLE
```

## Borrado

La regla de `lifecycle.json` conserva las 5 imágenes más recientes y expira el resto automáticamente:

```bash
aws ecr put-lifecycle-policy --repository-name mi-flask-app --lifecycle-policy-text file://lifecycle.json
aws ecr get-lifecycle-policy --repository-name mi-flask-app
```

La regla cuenta entradas del repositorio, no versiones de la aplicación: cada publicación registra también manifiestos sin etiqueta. Antes de usarla en producción conviene comprobar su efecto con `aws ecr start-lifecycle-policy-preview` y ajustar `countNumber`.
