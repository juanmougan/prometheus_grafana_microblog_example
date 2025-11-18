# README

Example of a Rails API monitored by Prometheus, with Grafana dashboards.

Things you may want to cover:

- Ruby version: see [.ruby_version](./.ruby_version)

- System dependencies

- Configuration

To get the app running, make sure to include a `.env` file in the root of the repo, including these variables:

```
POSTGRES_DB=prometheus_grafana_microblog_example_development
POSTGRES_USER=postgres
POSTGRES_PASSWORD=password
DATABASE_URL=postgres://postgres:password@postgres:5432/prometheus_grafana_microblog_example_development
RAILS_ENV=development
SECRET_KEY_BASE=your_secret_key_here_for_development
```

- Starting the app

Everything is dockerized, so it's as simple as `docker-compose up --build` (maybe `docker-compose down` before, if it's already running)

- How to run the test suite

- Services (job queues, cache servers, search engines, etc.)

- Deployment instructions
