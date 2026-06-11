\# 🗄️ PostgreSQL Backup System



Простая программа для резервного копирования PostgreSQL баз данных.



\---



\## 📥 Установка и запуск



1\. \*\*Скачайте\*\* `PostgreSQLBackup.exe`

2\. \*\*Запустите\*\* файл (никакой установки не требуется)



\---



\## 🐳 Требования



\### Вариант А: Docker (рекомендуется)

\- Установите \[Docker Desktop](https://www.docker.com/products/docker-desktop/)

\- Запустите PostgreSQL в Docker:

```cmd

docker run --name postgres\_backup -e POSTGRES\_PASSWORD=12345 -e POSTGRES\_USER=postgres -e POSTGRES\_DB=mydb -p 5432:5432 -d postgres

"# PostgreSQLBackup" 
