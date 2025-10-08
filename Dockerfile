# 1. Utiliser une image de base officielle Python
FROM python:3.11-slim

# 2. Définir le répertoire de travail dans le conteneur
WORKDIR /app

# 3. Copier les fichiers nécessaires dans le conteneur
COPY requirements.txt requirements.txt

# 4. Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copier le reste de l'application dans le conteneur
COPY . .

# 6. Spécifier le port utilisé par Flask
EXPOSE 5000

# 7. Définir la commande pour lancer l'application Flask
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]
