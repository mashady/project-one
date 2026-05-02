Overview
This project demonstrates a manual deployment of a full-stack web application (Laravel/PHP) on AWS. The goal is to understand networking basics, service communication, and secure manual configuration.

Architecture 

The infrastructure consists of the following components:


Compute: EC2 instance (Ubuntu) hosting the web application.


Database: Amazon RDS (MySQL) for persistent data storage.


Storage: Amazon S3 for storing media files and assets.


Security: IAM Roles used for EC2-to-S3 communication (no hardcoded keys).


Networking: Security Groups configured for web traffic (80/443) and database access.

Technical Tasks 


Server Setup: Manual deployment of the application on a Linux-based EC2.


Database Integration: Connecting the backend logic to an RDS instance.


Media Handling: Configuring the app to store and retrieve files from S3.


Security Best Practices: Implementing IAM Roles for secure resource access.

Prerequisites
AWS Account.

Basic knowledge of Linux terminal.

PHP/Laravel application ready for deployment.
# project-one
# project-one
# project-one
