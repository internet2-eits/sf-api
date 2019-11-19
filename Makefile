.PHONY: help

APP_NAME ?= $(shell grep 'app:' mix.exs | sed -e 's/\[//g' -e 's/ //g' -e 's/app://' -e 's/[:,]//g')
APP_VSN ?= $(shell grep 'version:' mix.exs | cut -d '"' -f2)
BUILD ?= $(shell git rev-parse --short HEAD)

help:
	@echo "$(APP_NAME):$(APP_VSN)-$(BUILD)"
	@perl -nle'print $& if m{^[a-zA-Z_-]+:.*?## .*$$}' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

## Build the Docker image
build:
	docker build --build-arg APP_NAME=$(APP_NAME) \
	  --build-arg APP_VSN=$(APP_VSN) \
	  -t $(APP_NAME):$(APP_VSN)-$(BUILD) \
	  -t $(APP_NAME):latest .

## Run the app in Docker
run:
	docker run --env-file config/docker.env \
	  --expose 4001 -p 4000:4001 \
	  --rm -it $(APP_NAME):latest

shell:
	docker run --env-file config/docker.env \
	  --expose 4001 -p 4000:4001 \
	  --rm -it $(APP_NAME):latest bash

deploy-stag:
	kubectl apply -f config/k8s/deployment.yml

redeploy:
	kubectl patch deployment sf-api -p "{\"spec\": {\"template\": {\"metadata\": { \"labels\": {  \"redeploy\": \"$(date +%s)\"}}}}}"

