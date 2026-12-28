# LocalStack for personal projects

LocalStack and the AWS CLI run with Docker Compose. You do not need to install the AWS CLI on your computer. Docker Desktop with Linux containers and Docker Compose v2 are required.

## Start (Git Bash)

1. Start the services: `docker compose up -d --wait`.
2. Check the health endpoint: `curl http://localhost:4566/_localstack/health`.

This setup uses LocalStack Community 4.14.0 without an account or auth token. This older version does not receive new updates. The `.env` file is optional.

## AWS CLI in a container

The `aws-local` Bash script runs the AWS CLI in a temporary Docker container and points it at LocalStack. From the project directory, run:

```bash
./aws-local s3 ls
./aws-local s3 mb s3://my-project-dev
./aws-local sqs create-queue --queue-name my-project-dev
./aws-local sqs list-queues
```

The CLI uses the local endpoint and dummy `test`/`test` credentials. It does not mount AWS credentials from your computer. Prefix resource names with your project name to avoid collisions.

## Connect an application

Configure your AWS SDK with:

```dotenv
AWS_ENDPOINT_URL=http://localhost:4566
AWS_ACCESS_KEY_ID=test
AWS_SECRET_ACCESS_KEY=test
AWS_DEFAULT_REGION=eu-central-1
```

If your SDK does not support `AWS_ENDPOINT_URL`, pass the endpoint explicitly when creating the client. Enable path-style addressing for S3.

To connect an application running in another container, attach it to the existing `personal-localstack` network and use `http://localstack:4566` as the endpoint. In the application's Compose file, declare the network with `external: true` and `name: personal-localstack`. The host port is bound to loopback only.

## Operations

```bash
docker compose logs -f localstack
docker compose stop
docker compose up -d --wait
docker compose down
```

Persistence for AWS resources is disabled, so recreate resources after a restart. **`docker compose down -v` removes the volume.**

The configuration does not mount the Docker socket. Services that create additional containers, such as Lambda, need extra configuration and access to the Docker Engine.

Documentation: [installation](https://docs.localstack.cloud/aws/getting-started/installation/), [auth tokens](https://docs.localstack.cloud/aws/getting-started/auth-token/), [AWS CLI](https://docs.localstack.cloud/aws/connecting/aws-cli/).
