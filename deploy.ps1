param (
    [string]$DockerUser,
    [string]$DockerToken
)

# Connexion Docker Hub
echo $DockerToken | docker login -u $DockerUser --password-stdin

# Arrêter et supprimer l'ancien conteneur s'il existe
docker stop flask_app -ErrorAction SilentlyContinue
docker rm flask_app -ErrorAction SilentlyContinue

# Récupérer la dernière image
docker pull $DockerUser/flask_devops_demo:latest

# Lancer le nouveau conteneur
docker run -d --name flask_app -p 5000:5000 $DockerUser/flask_devops_demo:latest