#!/bin/bash

RESOURCE_GROUP_NAME=terraform-state-rg
STAGE_SA_ACCOUNT=tfstagebackend2025ranjana2
DEV_SA_ACCOUNT=tfdevbackend2025ranjana
CONTAINER_NAME=tfstate

# Create resource group
az group create --name $RESOURCE_GROUP_NAME --location eastus

# Create storage account for staging environment
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $STAGE_SA_ACCOUNT --sku Standard_LRS --encryption-services "blob" --location eastus

# Create storage account for dev environment
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $DEV_SA_ACCOUNT --sku Standard_LRS --encryption-services "blob" --location eastus


# Create blob container for staging environment
#az storage container create --name $CONTAINER_NAME --account-name $STAGE_SA_ACCOUNT

# Create blob container for dev environment
#az storage container create --name $CONTAINER_NAME --account-name $DEV_SA_ACCOUNT

# Get access keys
STAGE_KEY=$(az storage account keys list --resource-group $RESOURCE_GROUP_NAME --account-name $STAGE_SA_ACCOUNT --query "[0].value" --output tsv)
DEV_KEY=$(az storage account keys list --resource-group $RESOURCE_GROUP_NAME --account-name $DEV_SA_ACCOUNT --query "[0].value" --output tsv)

# Create blob containers using access keys
az storage container create --name $CONTAINER_NAME --account-name $STAGE_SA_ACCOUNT --account-key $STAGE_KEY
az storage container create --name $CONTAINER_NAME --account-name $DEV_SA_ACCOUNT --account-key $DEV_KEY