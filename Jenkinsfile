pipeline {
    agent{
        label 'agent-shared-1'
    }
    // parameters{
    //     string (name:'TARGET',defaultValue:'dev',description:'Environment Value')
    //     choice (name:'LEVEL',choices : ['quick','full',],description : 'How much to run')
    //     booleanParam (name : 'Fail_on_purpose',defaultValue:false,description:'Fail the  build')
    // }
    // tools{
    //     jdk 'jdk-27'
    // }
    // environment {
    //     APP_NAME = 'sre-lab'
    //     greetings = "building${env.JOB_NAME}"
    // }

    stages {

        stage('terraform plan'){
            steps{
                sh '''terraform init
                terraform plan
                '''
            }
        }
        stage('terraformApply'){
            steps{
                sh '''
                terraform apply -auto-approve
                '''
            }
        }
    //     stage('Always run'){
    //         steps{
    //             echo "Target is ${params.TARGET},level is ${params.LEVEL}"
    //         }
        
    //     }
    //     stage('Java Version'){
    //         steps{
    //             sh 'java --version'
    //         }
    //     }
        
    //     stage('when full'){
    //         when{
    //             expression{
    //                 params.LEVEL == 'full'
    //             }
               
    //         }
    //          steps{
    //                 echo "Run in the full set"
    //             }
    //     }
        
    //     stage('info'){
    //         steps{
    //             echo "${greetings}, build number ${env.BUILD_NUMBER}"
    //         }
    //     }
    // }
    }
}
