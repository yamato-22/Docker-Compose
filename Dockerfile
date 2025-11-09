# Используем минимальный образ Python 3.10
FROM python:3.12-slim

# Устанавливаем рабочую директорию
WORKDIR /code

# Клонируем наши зависимости
COPY requirements.txt .

# Устанавливаем требуемые пакеты
RUN pip install --no-cache-dir -r requirements.txt

# Копируем приложение внутрь контейнера
COPY . .

# Команда для запуска сервера
CMD ["gunicorn", "-c", "gunicorn.conf.py", "django_app.wsgi:application"]
