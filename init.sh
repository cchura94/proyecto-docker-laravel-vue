echo "Levantando Contenedores Laravel + Vue con Docker"
cd backend_laravel_api_inventarios

docker compose up -d --build

docker compose exec -T backend_laravel cp .env.example .env
docker compose exec -T backend_laravel composer install
docker compose exec -T backend_laravel php artisan key:generate
docker compose exec -T backend_laravel php artisan optimize
docker compose exec -T backend_laravel php artisan migrate:fresh
docker compose exec -T backend_laravel php artisan db:seed

echo "Los contenedores están funcionando correctamente..."
