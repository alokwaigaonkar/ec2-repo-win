pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
                // docker build -t app-user2:1.0 .
                kind load docker-image user2:1.0 --name class
                '''
            }
        }

    } // end stages
} // end pipeline
