FROM python:3.9-slim

# Définir le répertoire de travail
WORKDIR /app

# Copier le fichier des dépendances et les installer
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copier le code source
COPY . .

# Exposer le port 5000
EXPOSE 5000

# Exécuter les tests avant de démarrer l'application
RUN python test_app.py

# Commande de démarrage
# Assurer que Flask écoute sur toutes les interfaces réseau (0.0.0.0)
# pour être accessible depuis d'autres conteneurs
CMD ["python", "app.py"]