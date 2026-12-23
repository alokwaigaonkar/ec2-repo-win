pipeline {
    agent {
        label 'agent-shared-1'
    }

    stages {
        

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'docker-user2',
                                 usernameVariable: 'DH_USER', passwordVariable: 'DH_TOKEN')]) {
                    sh '''
                    docker ps
                        echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin
                        docker push web:app-user2:1.0
                        docker logout
                    '''
                }
            }
        }

    } // end stages
} // end pipeline
