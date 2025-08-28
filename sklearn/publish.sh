ECR_URL=759206160044.dkr.ecr.us-west-2.amazonaws.com
REPO_URL=${ECR_URL}/churn-prediction-lambda
REMOTE_IMAGE_TAG="${REPO_URL}:v1"

LOCAL_IMAGE=churn-prediction-lambda

uv run aws ecr get-login-password \
  --region "us-west-2" \
| docker login \
  --username AWS \
  --password-stdin ${ECR_URL}

docker build --platform linux/amd64 -t ${LOCAL_IMAGE} .
docker tag ${LOCAL_IMAGE} ${REMOTE_IMAGE_TAG}
docker push ${REMOTE_IMAGE_TAG}

echo "Done"
  


