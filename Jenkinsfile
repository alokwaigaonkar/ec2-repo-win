pipeline {
    agent{
        label 'agent-shared-1'
    }

    // environment{
    //     AWS_DEFAULT_REGION = "us-east-1"
    //     AWS_ACCESS_KEY_ID = credentials('user2-key')
    //     AWS_SECRET_ACCESS_KEY = credentials('user2-secret-key')
    // }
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

        // stage('terraform plan'){
        //     steps{
                
        //         sh '''
        //         aws sts get-caller-identity
        //         terraform init
        //         terraform plan
        //         '''
        //     }
        // }
        // stage('terraformApply'){
        //     steps{
        //         sh '''
        //         terraform apply -auto-approve
        //         '''
        //     }

        stage('Dockerfile'){
            steps{
                sh ''' 
                docker build -t app-user2:1.0 .
                '''
            }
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
