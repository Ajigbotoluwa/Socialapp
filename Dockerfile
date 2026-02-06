FROM python:3.11-slim

#Stops Python from creating unnecessary compiled files. Keeps container clean.
ENV PYTHONDONTWRITEBYTECODE=1

#Ensures logs show in real-time
ENV PYTHONUNBUFFERED=1

WORKDIR /app
RUN apt-get update && apt-get install -y \
    curl \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs

COPY requirements.txt .

RUN pip install --upgrade pip && pip install -r requirements.txt

COPY package*.json ./

RUN npm install

COPY . .

RUN npm run build || true

RUN python manage.py collectstatic --noinput

EXPOSE 8000
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

