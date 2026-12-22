pipeline {
    agent any
    environment {
        PROJECT_KEY = 'FinPay_2500581'
        SONAR_URL   = 'http://localhost:9000'
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build Validation') {
            steps {
                sh 'test -f config/gateway.json'
                sh 'python3 -m json.tool config/gateway.json > /dev/null'
            }
        }
        stage('SonarQube Security Scan') {
            steps {
                sh "sonar-scanner -Dsonar.projectKey=${PROJECT_KEY} -Dsonar.sources=. -Dsonar.host.url=${SONAR_URL}"
            }
        }
        stage('Quality Gate Enforcement') {
            steps {
                script {
                    def response = sh(script: "curl -s ${SONAR_URL}/api/qualitygates/project_status?projectKey=${PROJECT_KEY}", returnStdout: true).trim()
                    echo "Quality Gate Response: ${response}"
                    if (response.contains('"status":"ERROR"') || response.contains('"status":"FAILED"')) {
                        error "Quality Gate Failed! Aborting pipeline."
                    }
                }
            }
        }
        stage('Docker Build & Deploy') {
            steps {
                sh 'docker build -t finpay-app:2500581 .'
                sh 'docker rm -f finpay-prod-2500581 || true'
                sh 'docker run -d --name finpay-prod-2500581 --restart unless-stopped -p 8082:80 finpay-app:2500581'
            }
        }
    }
}
