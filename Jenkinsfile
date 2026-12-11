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

        stage('Test') {
            steps {
                sh 'python3 -m unittest test_app.py'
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
    steps {
        sh '''
            echo "Application: $APP_NAME"
            echo "Environment: $DEPLOY_ENV"
            echo "Version: $APP_VERSION"
        '''
     }
   }
 }
}
