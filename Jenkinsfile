pipeline {
    agent any

    environment {
        APP_NAME = 'jenkins-devops-project'
        DEPLOY_ENV = 'development'
        APP_VERSION = '1.0.0'
    }

    stages {
        stage('Build') {
            steps {
                sh 'python3 -m py_compile app.py'
                sh 'echo "Build environment: $DEPLOY_ENV"'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t jenkins-python-app:1.0 .'
            }
        }

        stage('Credentials Test') {
            steps {
                withCredentials([string(
                    credentialsId: 'demo-api-token',
                    variable: 'API_TOKEN'
                )]) {
                    sh '''
                        if [ -n "$API_TOKEN" ]; then
                            echo "Credential loaded successfully"
                        else
                            exit 1
                        fi
                    '''
                }
            }
        }

        stage('Deploy') {
            environment {
                DEPLOY_ENV = 'production'
            }

            steps {
                sh '''
                    echo "Deploying $APP_NAME to $DEPLOY_ENV"

                    if docker container inspect python-app >/dev/null 2>&1; then
                        docker rm -f python-app
                    fi

                    docker run --name python-app jenkins-python-app:1.0
                '''
            }
        }
    }
}
