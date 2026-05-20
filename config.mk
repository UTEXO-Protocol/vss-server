# Variables.
ENVIRONMENT             ?=
APP_DIR                 ?= ./rust
DOCKERFILE              ?= ./rust/Dockerfile
IMAGE_TAG               ?= latest
REGISTRY_HOST           ?= ghcr.io/utexo-protocol
IMAGE_NAME              ?= vss-server
CURRENT_DATE_TIME       := $(shell date +'%Y-%m-%d')
LATEST_COMMIT           := $(shell git rev-parse --short HEAD)

# Image names.
IMAGE_VSS_BACKUP = $(REGISTRY_HOST)/$(IMAGE_NAME)$(ENVIRONMENT):$(CURRENT_DATE_TIME)-$(LATEST_COMMIT)
IMAGE_VSS_LATEST = $(REGISTRY_HOST)/$(IMAGE_NAME)$(ENVIRONMENT):$(IMAGE_TAG)
