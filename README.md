### Описание
Проект включает CRUD по пользователям, health-check, автоматическое создание таблицы users при старте и проверку входных данных, включая уникальность email.
API реализует маршруты `POST`, `GET`, `PUT`, `DELETE` по `/api/v1/users` и `GET /health`.

Приложение написано на Go с `gorilla/mux`, а подключение к MariaDB сделано через `go-sql-driver/mysql`

###   Значения в secrets 
```ini
  APP_PORT: "8080"
  DB_HOST: "mariadb"
  DB_PORT: "3306"
  DB_NAME: "usersdb"
  DB_USER: "appuser"
  DB_PASSWORD: "apppassword"
  MARIADB_ROOT_PASSWORD: "rootpass"
```
### Запуск в minikube
```bash
minikube ip
<ip-addres>

echo "ip-addres myapp.local" | sudo tee -a /etc/hosts
kubectl apply -f K8S/k8s-app.yaml 
```
### Проверки
```bash
curl http://myapp.local/health

curl -X POST http://myapp.local/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice Johnson","email":"alice@example.com","age":29}'

curl http://myapp.local/api/v1/users

curl http://myapp.local/api/v1/users/1

curl -X PUT http://myapp.local/api/v1/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice Cooper","email":"alice.cooper@example.com","age":30}'

curl -X DELETE http://myapp.local/api/v1/users/1
```
