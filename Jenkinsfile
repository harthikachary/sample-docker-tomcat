pipeline{
    agent any
    stages{
        stage('docker-img'){
            steps{
                sh 'docker build -t harthikk1/webapp /home/ec2-user/web-app'
            }
        }
        stage('docker-deploy'){
            steps{
                sh 'docker run -itd -p 8088:8080 harthikk1/webapp'
            }
        }
        stage('docker-push'){
            steps{
                script{
                      withDockerRegistry(credentialsId: 'Docker-cred') {
                    sh 'docker push harthikk1/webapp'
                              }
                }
            }
        }
    }
}
