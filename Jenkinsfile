pipeline {
    agent any
    options {
        // This is required if you want to clean before build
        skipDefaultCheckout(true)
    }
    stages {
        stage('Code clone') {
            steps {
                git url: 'https://github.com/kabir-afk/Geocipher.git', branch: 'main'
                dir('Geocipher-frontend') {
                    git url: 'https://github.com/kabir-afk/Geocipher-frontend.git', branch: 'main'
                }
                dir('Geocipher-backend') {
                    git url: 'https://github.com/kabir-afk/Geocipher-backend.git', branch: 'main'
                }
            }
        }
        stage('Build') {
            steps {
                dir('Geocipher-backend') {
                    sh 'docker build -t gc-backend:v2 .'
                }
                dir('Geocipher-frontend') {
                    sh 'docker build -t gc-frontend:v2 .'
                }
            }
        }
        stage('Test') {
            steps {
                echo 'performing tests . . .'
            }
        }
        stage('Push to docker hub') {
            steps {
                withCredentials([usernamePassword(
                        credentialsId:'dockerHubCreds',
                        usernameVariable:'dockerHubUsername',
                        passwordVariable:'dockerHubPassword',
                    )]) {
                        sh "docker login -u ${env.dockerHubUsername} -p ${env.dockerHubPassword}"

                        sh "docker image tag gc-backend:v2  ${env.dockerHubUsername}/gc-backend:v2"
                        sh "docker image tag gc-frontend:v2  ${env.dockerHubUsername}/gc-frontend:v2"

                        sh "docker push ${env.dockerHubUsername}/gc-backend:v2"
                        sh "docker push ${env.dockerHubUsername}/gc-frontend:v2"
                }
            }
        }
        stage('Deploy') {
            steps {
                    withCredentials([
                            file(credentialsId:'gc-frontend-env', variable:'FRONTEND_ENV_FILE'),
                            file(credentialsId:'gc-backend-env', variable:'BACKEND_ENV_FILE')
                        ]) {
                        sh 'cp -f --remove-destination "$FRONTEND_ENV_FILE" ./Geocipher-frontend/.env'
                        sh 'cp -f --remove-destination "$BACKEND_ENV_FILE" ./Geocipher-backend/.env'

                        sh "docker compose -f 'compose.yml' -f 'compose.dev.yml' up -d"
                    }
            }
        }
    }
    post {
        // Clean after build
        always {
            cleanWs(cleanWhenNotBuilt: false,
                    deleteDirs: true,
                    disableDeferredWipeout: true,
                    notFailBuild: true,
                    patterns: [[pattern: '.gitignore', type: 'INCLUDE']],
        )}
    }
}
