pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
                kind load docker-image user2:1.0 --name class
                '''
            }
        }

    } // end stages
} // end pipeline
