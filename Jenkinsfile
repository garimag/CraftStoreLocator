node('iOS Node') {

    stage('Build') {

        // Checkout files.
        checkout([
            $class: 'GitSCM',
            branches: [[name: 'master']],
            doGenerateSubmoduleConfigurations: false,
            extensions: [], submoduleCfg: [],
            userRemoteConfigs: [[
                name: 'bitbucket',
                url: 'git clone https://garima1@bitbucket.org/hamaikai/craftstorelocator_ios.git'
            ]]
        ])

        // Build
        sh 'xcodebuild -scheme "CraftStore" -configuration "Debug" build test -destination "platform=iOS Simulator,name=iPhone 8,OS=11.3"'
    }
}