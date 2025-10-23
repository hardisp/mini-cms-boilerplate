# Mini CMS Project 

## Getting Started


## Makefile

### Overview

| Command                     | Description                        |
| --------------------------- | ---------------------------------- |
| `make up`                   | Start your local Docker containers |
| `make artisan migrate`      | Run Laravel migrations locally     |
| `make deploy`               | Deploy to Railway via Dockerfile   |
| `make logs-prod`            | Tail live logs from production     |
| `make prod-artisan migrate` | Run migrations on Railway directly |
| `make prod-db`              | Connect to Railway MySQL           |
| `make open`                 | Opens live deployed app in browser |


### Summary

| Feature                    | Description                         | Status |
| -------------------------- | ----------------------------------- | ------ |
| Local Docker build/run     | `make up` / `make down`             | ✅      |
| Laravel commands           | `make artisan`                      | ✅      |
| Database seeding           | `make reset-db`                     | ✅      |
| Railway deploy             | `make deploy`                       | ✅      |
| Remote Artisan & DB access | `make prod-artisan`, `make prod-db` | ✅      |
| Unified dev+prod workflow  | Single Makefile                     | ✅      |
