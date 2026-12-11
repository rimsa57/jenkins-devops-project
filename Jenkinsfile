pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh 'python3 -m py_compile app.py'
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
            credentialsId: 'wrong-api-token',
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
                echo 'Simulated deployment successful'
            }
        }
    }
}
