# Automated MongoDB Backups with Cloudflare R2

A DevOps project that automates MongoDB database backups every 12 hours, compresses them into timestamped archives, uploads them to Cloudflare R2 object storage, and provides an automated database recovery workflow.

Project URL: https://roadmap.sh/projects/automated-backups

## Overview

Database backups are essential for protecting data against accidental deletion, corruption, infrastructure failures, and other disaster recovery scenarios.

This project demonstrates how to:

* Run MongoDB in a Docker container
* Create scheduled database backups
* Compress backups into timestamped archives
* Upload backups to Cloudflare R2
* Automate backup execution using Cron
* Restore the latest backup when needed

## Architecture

```text
MongoDB (Docker)
       │
       ▼
   mongodump
       │
       ▼
 Compressed Backup
       │
       ▼
   AWS CLI
       │
       ▼
Cloudflare R2
       │
       ▼
 Object Storage
```

## Tech Stack

* AWS EC2
* Ubuntu
* Docker
* MongoDB 7
* Cloudflare R2
* AWS CLI
* Bash
* Cron

## Features

* Automated MongoDB backups
* Timestamped backup archives
* Cloudflare R2 object storage integration
* Scheduled execution every 12 hours
* Automated database restore workflow
* Docker-based deployment
* Secure credential management using environment variables

## Project Structure

```text
.
├── backup_mongodb.sh
├── restore_mongodb.sh
├── .env
├── backups/
├── restore/
├── .gitignore
└── README.md
```

## MongoDB Setup

Run MongoDB using Docker:

```bash
docker run -d \
  --name mongodb \
  -p 27017:27017 \
  -v mongodb_data:/data/db \
  mongo:7
```

Verify the container:

```bash
docker ps
```

## Cloudflare R2 Setup

1. Create a Cloudflare R2 bucket.
2. Generate an R2 API token with Object Read and Write permissions.
3. Configure AWS CLI:

```bash
aws configure
```

Provide:

```text
AWS Access Key ID
AWS Secret Access Key
Region: auto
Output Format: json
```

## Environment Variables

Create a `.env` file:

```bash
R2_BUCKET_NAME=your-bucket-name
R2_ENDPOINT_URL=https://your-account-id.r2.cloudflarestorage.com
```

Load the variables:

```bash
source .env
```

## Running a Backup

Execute:

```bash
./backup_mongodb.sh
```

The script will:

1. Create a MongoDB dump.
2. Compress the dump into a timestamped archive.
3. Upload the archive to Cloudflare R2.

## Restoring the Database

Execute:

```bash
./restore_mongodb.sh
```

The script will:

1. Download the most recent backup from Cloudflare R2.
2. Extract the archive.
3. Restore the MongoDB database.

## Scheduling Automated Backups

Open the crontab:

```bash
crontab -e
```

Add:

```cron
0 */12 * * * /home/ubuntu/backup_mongodb.sh >> /home/ubuntu/backup.log 2>&1
```

Verify:

```bash
crontab -l
```

This schedules backups every 12 hours.

## Verifying Uploaded Backups

```bash
aws s3 ls s3://$R2_BUCKET_NAME \
--endpoint-url "$R2_ENDPOINT_URL"
```

Example output:

```text
projectdb-20260531-091016.tar.gz
projectdb-20260531-120000.tar.gz
projectdb-20260601-000000.tar.gz
```

## Security Considerations

Never commit:

* `.env`
* Cloudflare API credentials
* AWS credentials
* Backup archives
* Log files

Recommended `.gitignore`:

```gitignore
.env
backups/
restore/
*.dump
*.tar.gz
backup.log
```

## Learning Outcomes

This project provided hands-on experience with:

* Database backup strategies
* Disaster recovery workflows
* MongoDB administration
* Docker container management
* Cloud object storage
* Bash scripting
* Cron automation
* Infrastructure operations

## Future Improvements

* Backup retention policies
* Automatic cleanup of old backups
* Email or Slack notifications
* Incremental backups
* GitHub Actions scheduling
* Multi-region backup replication

## Reference

Roadmap.sh Project:

https://roadmap.sh/projects/automated-backups
