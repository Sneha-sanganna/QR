pipeline {
    agent any

    stages {
        stage('Clone Code') {
            steps {
                git branch: 'main', url: 'https://github.com/Sneha-sanganna/QR.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat 'docker build -t qr-app .'
            }
        }

        stage('Run Container') {
            steps {
                bat 'docker rm -f qr-container || echo Container does not exist'
                bat 'docker run -d -p 3000:3000 --name qr-container qr-app'
            }
        }
    }
}