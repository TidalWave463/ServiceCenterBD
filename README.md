# База данных сервисного центра (PostgreSQL)

Проект реляционной базы данных для учета клиентов, устройств, мастеров, справочника услуг и заказов сервисного центра. Репозиторий включает проектирование, SQL-скрипты развертывания, нагрузочное тестирование, оптимизацию запросов, настройку ролевой безопасности и резервное копирование.
## Установка

1. Последовательный запуск SQL-скриптов:bash
```
psql -U postgres -f sql/01_create_database.sql
psql -U postgres -d service_center_db -f sql/02_schema.sql
psql -U postgres -d service_center_db -f sql/03_seed.sql
psql -U postgres -d service_center_db -f sql/04_queries.sql
psql -U postgres -d service_center_db -f sql/05_dml_transactions.sql
psql -U postgres -d service_center_db -f sql/06_benchmark_data.sql
psql -U postgres -d service_center_db -f sql/07_indexes.sql
```
2. Настройка безопасности и ролей:
Перед выполнением sql/08_roles.sql задайте надежные пароли для ролей observer и operator и укажите актуальное имя базы данных:bash

"psql -U postgres -d service_center_db -f sql/08_roles.sql"

Используйте код с осторожностью.
3. Восстановление из резервной копии (альтернативный способ):bash
```
createdb -U postgres service_center_db
pg_restore -U postgres -d service_center_db --no-owner backup/database.dump
```

В репозитории не хранятся учетные данные и реальные пароли от СУБД. Для прикладных ролей в 08_roles.sql используются плейсхолдеры pass_*

## License

ASV © Amongus sussy vent
