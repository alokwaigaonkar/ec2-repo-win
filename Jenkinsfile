pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
              docker images list
                '''
            }
        }

    } // end stages
} // end pipeline
