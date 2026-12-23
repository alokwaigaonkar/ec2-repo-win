pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
              docker push "web:app-user:1.0"
                '''
            }
        }

    } // end stages
} // end pipeline
