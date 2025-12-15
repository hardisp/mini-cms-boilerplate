-- Create default CMS database and user
CREATE DATABASE IF NOT EXISTS cms CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user 'cms' with password 'root'
CREATE USER IF NOT EXISTS 'cms'@'%' IDENTIFIED BY 'password';

-- Grant all privileges on cms database
GRANT ALL PRIVILEGES ON cms.* TO 'cms'@'%' WITH GRANT OPTION;

-- Flush privileges to apply changes
FLUSH PRIVILEGES;

