set -e

NAME="devops-kubernates-demo-app"
USERNAME="saidubundukamara"
IMAGE="$USERNAME/$NAME:latest"

echo "Building docker image..."

docker build -t $IMAGE .

echo "Pushing docker image..."
docker push $IMAGE

echo "Applying k8s manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting the pods ..."
kubectl get pods

echo "Getting the services ..."
kubectl get services

echo "fetching the main service ..."
kubectl get service $NAME-service