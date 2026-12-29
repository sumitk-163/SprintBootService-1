pipeline {
    agent any

    parameters {
        string(
            name: 'IMAGE_TAG',
            defaultValue: '1.0-5',
            description: 'Docker image tag from Job 1'
        )
    }

    environment {
        IMAGE_NAME = 'sumit250/spring-01'
    }

    stages {

        stage('Kubernetes Connection') {
            steps {
                withCredentials([
                    file(
                        credentialsId: 'kubeconfig',
                        variable: 'KUBECONFIG'
                    )
                ]) {
                    sh '''
                        echo "Checking Kubernetes Connection"
                        kubectl get nodes -o wide
                    '''
                }
            }
        }

        stage('Deploy Application') {
            steps {
                withCredentials([
                    file(
                        credentialsId: 'kubeconfig',
                        variable: 'KUBECONFIG'
                    )
                ]) {
                    sh '''
                        echo "Creating Kubernetes Deployment"

                        kubectl create deployment spring-01 \
                          --image=$IMAGE_NAME:$IMAGE_TAG \
                          --dry-run=client -o yaml | kubectl apply -f -

                        echo "Scaling Application"

                        kubectl scale deployment spring-01 --replicas=2

                        echo "Creating Kubernetes Service"

                        kubectl expose deployment spring-01 \
                          --name=spring-01-service \
                          --type=NodePort \
                          --port=8080 \
                          --target-port=8080 \
                          --dry-run=client -o yaml | kubectl apply -f -
                    '''
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                withCredentials([
                    file(
                        credentialsId: 'kubeconfig',
                        variable: 'KUBECONFIG'
                    )
                ]) {
                    sh '''
                        echo "Checking Deployment"

                        kubectl rollout status deployment/spring-01 \
                          --timeout=180s

                        echo "Checking Pods"

                        kubectl get pods -o wide

                        echo "Checking Services"

                        kubectl get svc

                        echo "Checking Deployment Status"

                        kubectl get deployments
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Kubernetes Deployment Successful!'
        }

        failure {
            echo 'Kubernetes Deployment Failed!'
        }
    }
}
