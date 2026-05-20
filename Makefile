# Makefile Variables.
include config.mk

# Docker BuildKit.
export DOCKER_BUILDKIT=1

.PHONY: build push docker print-images help

build: ## Build VSS server Docker image (backup + latest tags).
	docker build \
		-f "$(DOCKERFILE)" \
		-t "$(IMAGE_VSS_BACKUP)" \
		-t "$(IMAGE_VSS_LATEST)" \
		"$(APP_DIR)"

push: ## Push VSS server Docker images.
	docker push "$(IMAGE_VSS_BACKUP)" && \
	docker push "$(IMAGE_VSS_LATEST)"

docker: ## Build and push VSS server Docker images.
	$(MAKE) build push

print-images: ## Print resolved image tags.
	@echo "Backup image: $(IMAGE_VSS_BACKUP)"
	@echo "Latest image: $(IMAGE_VSS_LATEST)"

help: ## Show this help.
	@awk 'BEGIN {FS = ":.*## "}; /^[a-zA-Z_-]+:.*## / {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)
