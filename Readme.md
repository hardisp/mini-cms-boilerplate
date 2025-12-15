# 📘 Mini CMS Boilerplate — Laravel + Filament + GraphQL + Docker

This project is a **modern CMS boilerplate** built with **Laravel**, powered by **Filament** for the admin panel and **Lighthouse GraphQL** for microservice integration.  
It’s fully containerized using Docker for both local development and production (e.g. Railway).

---

## 🚀 Features

- ⚙️ **Laravel** backend
- 🧩 **Filament v3** for admin CMS
- 🖼️ **Spatie Media Library** for image uploads
- 🏷️ **Spatie Tags** for post tagging and categorization
- 🔎 **SEO Meta Management** (custom model)
- 🧠 **GraphQL API** (Lighthouse)
- 🐳 **Dockerized stack** with Nginx, PHP-FPM, MySQL, Redis, Supervisor
- 🔁 One-command environment control with `Makefile`

---

## 🧱 Project structure

```
main-root/
│
├── app/                     # Laravel application
│   ├── artisan
│   ├── composer.json
│   ├── public/
│   └── ...
│
├── deployment/              # Docker setup
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── nginx.conf
│   ├── supervisor.conf
│   └── entrypoint.sh
│
├── Makefile                 # Development shortcuts
└── README.md
```

---

## 🐳 Quick start (local development)

### 1️⃣ Clone the repo

```bash
git clone https://github.com/yourname/mini-cms.git
cd mini-cms
```

## DB Setup

Copy `init-db.example.sql → init-db.sql for local development.`

```sh
cp deployment/init-db.example.sql deployment init-db.sql
```

Make sure any user bd credential are same with the env on `./app` folder

### 2️⃣ Build Docker images

```bash
make build
```

### 3️⃣ Start all containers

```bash
make up
```

This will spin up:
- PHP 8.3 + Nginx app container
- MySQL database
- Redis server

---

## ⚙️ 4️⃣ Initialize Laravel (first-time setup)

You’ll install Laravel **inside the container** so it matches production PHP/Composer versions.

```bash
make bash
```

Inside the container:
```bash
cd /var/www/html
composer create-project laravel/laravel .
```

Then generate your `.env`:
```bash
cp .env.example .env
php artisan key:generate
exit
```

Now Laravel is fully installed in `/app`.

---

## 🗄️ 5️⃣ Database setup

Make sure your `.env` inside `app/` contains:

```dotenv
DB_CONNECTION=mysql
DB_HOST=db
DB_PORT=3306
DB_DATABASE=cms
DB_USERNAME=root
DB_PASSWORD=root

REDIS_HOST=redis
REDIS_PORT=6379
```

Then run migrations:

```bash
make artisan migrate
```

---

## 🧩 6️⃣ Install base CMS packages

Inside the container (`make bash`):

```bash
composer require filament/filament:"^3.0" -W
php artisan filament:install --panels

composer require spatie/laravel-medialibrary
php artisan vendor:publish --provider="Spatie\MediaLibrary\MediaLibraryServiceProvider"

composer require spatie/laravel-tags
php artisan vendor:publish --provider="Spatie\Tags\TagsServiceProvider" --tag="migrations"
php artisan vendor:publish --provider="Spatie\Tags\TagsServiceProvider" --tag="config"

composer require nuwave/lighthouse
php artisan vendor:publish --provider="Nuwave\Lighthouse\LighthouseServiceProvider"

php artisan migrate
```

✅ This sets up:
- Filament Admin UI (`/admin`)
- Media Library (`media` table)
- Tags system (`tags`, `taggables`)
- GraphQL endpoint (`/graphql`)

---

## 🔐 7️⃣ Create a Filament admin user

```bash
php artisan make:filament-user
```

Use the email/password you choose to log in at:  
👉 [http://localhost:8000/admin](http://localhost:8000/admin)

---

## 🧠 8️⃣ Useful Makefile commands

| Command | Description |
|----------|-------------|
| `make build` | Build Docker images |
| `make up` | Start containers |
| `make down` | Stop containers |
| `make bash` | Enter app container |
| `make artisan migrate` | Run migrations |
| `make logs` | View app logs |
| `make restart` | Restart stack |
| `make clean` | (optional) Remove all containers and networks |

---

## 🧰 9️⃣ Managing environment

If you change `.env` variables, restart containers:
```bash
make down
make up
```

For full rebuild:
```bash
make build
make up
```

---

## 🧾 10️⃣ Deployment (Railway)

- Push this repository to GitHub.
- On Railway, create a new project → Deploy from GitHub.
- Set the build path to `deployment/`.
- Add environment variables:
  ```
  APP_ENV=production
  APP_KEY=base64:...
  DB_CONNECTION=mysql
  DB_HOST=${{MYSQLHOST}}
  DB_PORT=${{MYSQLPORT}}
  DB_DATABASE=${{MYSQLDATABASE}}
  DB_USERNAME=${{MYSQLUSER}}
  DB_PASSWORD=${{MYSQLPASSWORD}}
  ```
- Railway will build and run the same Docker image.

---

## 🧠 Next Steps

- Create Eloquent models for `Page`, `Post`, `Category`, `Menu`, and `SeoMeta`.
- Build Filament Resources for managing those.
- Define your GraphQL schema in `graphql/schema.graphql`.
- Add tests and CI/CD workflows.

---

## 🧾 License

MIT © 2025 — Built with ❤️ for developer productivity.