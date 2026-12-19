pipeline {

    agent any

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'main',
                url: 'https://github.com/Rishav-1743/DevOps-Exam-Platform.git'
            }
        }


        stage('Terraform Init') {

            steps {

                withAWS(credentials: 'aws-terraform-creds') {

                    dir('terraform') {

                        sh 'terraform init'

                    }
                }
            }
        }


        stage('Terraform Validate') {

            steps {

                dir('terraform') {

                    sh 'terraform validate'

                }
            }
        }


        stage('Terraform Plan') {

            steps {

                withAWS(credentials: 'aws-terraform-creds') {

                    dir('terraform') {

                        sh 'terraform plan'

                    }
                }
            }
        }


        stage('Terraform Apply') {

            steps {

                withAWS(credentials: 'aws-terraform-creds') {

                    dir('terraform') {

                        sh 'terraform apply -auto-approve'

                    }
                }
            }
        }
    }
}
