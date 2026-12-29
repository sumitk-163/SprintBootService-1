
pipeline {
    agent any

    tools {
        maven 'Maven3'
    }

    environment {
        IMAGE_NAME = 'YOUR_DOCKERHUB_USERNAME/spring-01'
        IMAGE_TAG = "1.0-${BUILD_NUMBER}"
    }

    stages {

        stage('Git Checkout') {
            steps {
                git branch: 'master',
                    url: 'https://github.com/sumitk-163/SprintBootService-1.git'
            }
        }

        stage('Maven Build') {
            steps {
                sh 'mvn clean package'

                sh '''
                    ls -lh target/*.jar
                    cp target/*.jar target/app.jar
                '''
            }
        }

        stage('Docker Build') {
            steps {
                sh '''
                    docker build -t $IMAGE_NAME:$IMAGE_TAG .
                '''
            }
        }

        stage('Docker Push') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-creds',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASS'
                    )
                ]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login \
                        -u "$DOCKER_USER" --password-stdin

                        docker push $IMAGE_NAME:$IMAGE_TAG

                        docker logout
                    '''
                }
            }
        }
    }

    post {
        success {
            build job: 'job2-deployment',
                parameters: [
                    string(name: 'IMAGE_TAG', value: IMAGE_TAG)
                ],
                wait: false
        }
    }
}
