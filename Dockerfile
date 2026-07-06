FROM python:3.10.20

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1


ENV FLASK_APP=material.py
ENV FLASK_ENV=development

EXPOSE 5000

CMD flask db upgrade && flask run --host=0.0.0.0 --port=5000
# CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]
