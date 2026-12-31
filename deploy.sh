#!/usr/bin/env bash

# Run from the directory to upload. Export AWS_SESSION_TOKEN for temporary credentials.
: "${AWS_ACCESS_KEY_ID:?Set AWS_ACCESS_KEY_ID}"
: "${AWS_SECRET_ACCESS_KEY:?Set AWS_SECRET_ACCESS_KEY}"
: "${S3_PATH:?Set S3_PATH to s3://bucket or s3://bucket/prefix}"

region=${AWS_REGION:-${AWS_DEFAULT_REGION:-}}
: "${region:?Set AWS_REGION or AWS_DEFAULT_REGION}"

if [[ "$S3_PATH" != s3://[!/]* ]]; then
    printf '%s\n' 'S3_PATH must be an S3 URI such as s3://bucket/prefix.' >&2
    exit 1
fi

exec aws s3 cp . "$S3_PATH" --recursive --region "$region" --no-follow-symlinks \
    --exclude '.git' --exclude '.git/*' \
    --exclude '.aws' --exclude '.aws/*' \
    --exclude '.agents' --exclude '.agents/*' \
    --exclude '.codex' --exclude '.codex/*'
