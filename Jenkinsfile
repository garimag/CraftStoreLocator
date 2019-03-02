pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                /*checkout([
                    $class: 'GitSCM',
                    branches: [[name: 'master']],
                    doGenerateSubmoduleConfigurations: false,
                    extensions: [], submoduleCfg: [],
                    userRemoteConfigs: [[
                        name: 'git',
                        url: 'git@bitbucket.org:hamaikai/craftstorelocator_ios.git'
                    ]]
                ])*/
                
                checkout scm
                
                sh 'pwd'
                
                dir('CraftStore') {
                    sh 'pwd'
                }

            // Build
            sh 'xcodebuild -scheme "CraftStore" -configuration "Debug" build test -destination "platform=iOS Simulator,name=iPhone 8,OS=12.1"'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing..'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Deploying....'
            }
        }
    }
}
/*node{

    stage('Build') {

        // Checkout files.
        checkout([
            $class: 'GitSCM',
            branches: [[name: 'master']],
            doGenerateSubmoduleConfigurations: false,
            extensions: [], submoduleCfg: [],
            userRemoteConfigs: [[
                name: 'bitbucket',
                url: 'git@bitbucket.org:hamaikai/craftstorelocator_ios.git'
            ]]
        ])

        // Build
        sh 'xcodebuild -scheme "CraftStore" -configuration "Debug" build test -destination "platform=iOS Simulator,name=iPhone 8,OS=11.3"'
    }
}*/