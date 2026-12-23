pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
                docker build -t app-user2:1.0 .
                '''
            }
        }

    } // end stages
} // end pipeline
