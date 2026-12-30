# URI de la imagen publicada

El número de cuenta de AWS se ha sustituido por `<ACCOUNT_ID>`. Región: `us-east-1`.

| Etiqueta | URI |
|---|---|
| Versión semántica | `<ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:v1.0.0` |
| Hash del commit | `<ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:1e39541` |

Las dos etiquetas se publicaron sobre la misma imagen, con este digest:

```
sha256:f5b4fcf1a7e7a963fb21468f68345a71848133e2ed37ca70a46432f2f3b7944e
```

El repositorio de ECR se eliminó en la limpieza final, por lo que estas URI ya no están activas.

## Login, push y pull

```bash
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com

docker tag mi-flask-app:v1.0.0 <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:v1.0.0
docker tag mi-flask-app:v1.0.0 <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:1e39541

docker push <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:v1.0.0
docker push <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:1e39541

docker pull <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/mi-flask-app:v1.0.0
```

Evidencias: `evidencia de login.png`, `evidencia de push 1.png`, `evidencia de push 2.png` y `evidencia de pull.png`.
