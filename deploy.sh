#!/bin/bash

# Antigravity Engine - Cloud Run Deployment Script
# Usage: ./deploy.sh [PROJECT_ID]

PROJECT_ID=$1

if [ -z "$PROJECT_ID" ]; then
    echo "Usage: ./deploy.sh [PROJECT_ID]"
    exit 1
fi

SERVICE_NAME="antigravity-engine"
REGION="asia-southeast1" # region for Indonesia/Papua Barat Daya context

echo "----------------------------------------------------------"
echo "🚀 Deploying $SERVICE_NAME to Google Cloud Run..."
echo "Project ID: $PROJECT_ID"
echo "----------------------------------------------------------"

# 1. Enable necessary Google Cloud APIs
echo "🔄 Enabling APIs..."
gcloud services enable artifactregistry.googleapis.com run.googleapis.com cloudbuild.googleapis.com --project $PROJECT_ID

# 2. Build and Push to Google Artifact Registry (using Cloud Build)
echo "📦 Building and pushing container image..."
gcloud builds submit --tag gcr.io/$PROJECT_ID/$SERVICE_NAME --project $PROJECT_ID

# 3. Deploy to Cloud Run
echo "🌍 Deploying to Cloud Run..."
gcloud run deploy $SERVICE_NAME \
    --image gcr.io/$PROJECT_ID/$SERVICE_NAME \
    --platform managed \
    --region $REGION \
    --allow-unauthenticated \
    --project $PROJECT_ID \
    --port 8080

echo "----------------------------------------------------------"
echo "✅ Deployment finished!"
echo "Check your service URL above."
echo "----------------------------------------------------------"
