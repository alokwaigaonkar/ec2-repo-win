pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
               kubectl run web --image=user2:1.0
                '''
            }
        }

    } // end stages
} // end pipeline
