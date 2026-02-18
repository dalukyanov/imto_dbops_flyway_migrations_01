- name: Install PostgreSQL Client
  run: sudo apt-get install -y postgresql-client

- name: Run SELECT query
  run: |
    PGPASSWORD=testpassword psql -h localhost -U testuser -d testdb -c "SELECT * FROM flyway_schema_history;"
    