pipeline {
    agent any

    parameters {
        string(
            name: 'IMAGE_TAG',
            defaultValue: '1.0-5',
            description: 'Docker image tag'
        )
    }

    environment {
        IMAGE_NAME = 'sumit250/spring-01'
    }

    stages {

        stage('Kubernetes Connection') {
            steps {
                withCredentials([
                    file(credentialsId: 'kubeconfig',
                         variable: 'KUBECONFIG')
                ]) {
                    sh 'kubectl get nodes'
                }
            }
        }

        stage('Deploy Application') {
            steps {
                withCredentials([
                    file(credentialsId: 'kubeconfig',
                         variable: 'KUBECONFIG')
                ]) {
                    sh '''
                        kubectl apply -f k8s/deployment.yaml

                        kubectl set image deployment/spring-01 \
                        spring-01=$IMAGE_NAME:$IMAGE_TAG

                        kubectl apply -f k8s/service.yaml

                        kubectl rollout status deployment/spring-01 \
                        --timeout=180s
                    '''
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                withCredentials([
                    file(credentialsId: 'kubeconfig',
                         variable: 'KUBECONFIG')
                ]) {
                    sh '''
                        kubectl get deployments
                        kubectl get pods -o wide
                        kubectl get svc
                    '''
                }
            }
        }
    }
}
