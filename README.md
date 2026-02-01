# Incubyte SM Kata — Employee CRUD

Lightweight Rails application implementing an Employee resource and salary calculation endpoints, built using TDD.

## Features

- **Employee CRUD**: Manage employees (index, show, create, update, destroy).
- **Salary Calculation**: Endpoint (`GET /employees/:id/salary`) to calculate gross, deductions, and net salary based on tax rules (India: 10%, US: 12%, Others: 0%).
- **Salary Metrics**: Endpoint (`GET /salary_metrics`) to provide aggregated salary statistics by country and job title.

## Prerequisites

- Ruby 3.3.0
- Bundler
- SQLite3 (used for development and test)

## Setup (local)

1. **Install gems**:
   ```bash
   bundle install
   ```

2. **Prepare the database**:
   ```bash
   bin/rails db:create db:migrate
   ```

## Running the app

Start the Rails server:
```bash
bin/rails server
```
Then open http://localhost:3000

## API Endpoints

- `GET /employees` — list employees
- `GET /employees/:id` — show employee
- `POST /employees` — create employee
- `PUT /employees/:id` — update employee
- `DELETE /employees/:id` — delete employee
- `GET /employees/:id/salary` — calculate deductions / net salary
- `GET /salary_metrics` — aggregated metrics by country (min, max, avg) and job title (avg)

## Running tests

Run the full test suite with:
```bash
bundle exec rspec
```

Run a single spec file:
```bash
bundle exec rspec spec/requests/employees_spec.rb
```

## Notes

- This project uses SQLite by default so it is easy to run locally.
- Code style is enforced using `rubocop`.

## Next steps

- Add authentication and authorization.
- specific filtering for salary metrics.
