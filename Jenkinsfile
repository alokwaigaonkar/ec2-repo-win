pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
              kubectl get pod
                '''
            }
        }

    } // end stages
} // end pipeline
