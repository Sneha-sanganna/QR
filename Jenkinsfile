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
                sh 'docker build -t qr-app .'
            }
        }

        stage('Run Container') {
            steps {
                sh 'docker rm -f qr-container || true'
                sh 'docker run -d -p 3000:3000 --name qr-container qr-app'
            }
        }
    }
}