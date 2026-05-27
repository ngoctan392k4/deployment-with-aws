#!/bin/bash
set -e

S3_BUCKET_STATIC_WEB=$1

cd frontend

npm install
npm run build

echo "BUCKET=$S3_BUCKET_STATIC_WEB"

aws s3 sync out/ s3://$S3_BUCKET_STATIC_WEB --delete