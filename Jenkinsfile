// Jenkins declarative pipeline — fintech controls from the eBook, Chapter 4.
// agent none at the top: the controller never runs builds (executor count 0).
pipeline {
  agent none
  options {
    timeout(time: 30, unit: 'MINUTES')
    disableConcurrentBuilds()
    timestamps()
  }
  environment {
    IMAGE = "registry.example.com/payments"
  }
  stages {
    stage('Test') {
      agent { label 'k8s-nonprod' }   // ephemeral Kubernetes agent
      steps { sh 'python3 -m unittest discover -s tests -v' }
    }
    stage('Scan') {
      agent { label 'k8s-nonprod' }
      steps {
        // Secret, dependency and image scans block by policy (Problem 9).
        sh './scripts/scan.sh'
      }
    }
    stage('Build once') {
      agent { label 'k8s-build' }
      steps {
        sh '''
          docker build -t "$IMAGE:$GIT_COMMIT" .
          docker push "$IMAGE:$GIT_COMMIT"
          docker inspect --format='{{index .RepoDigests 0}}' "$IMAGE:$GIT_COMMIT" > digest.txt
        '''
        stash name: 'digest', includes: 'digest.txt'
      }
    }
    stage('Approve production') {
      when { branch 'main' }
      agent none
      steps {
        // Segregation of duties: author cannot be the only approver.
        input message: 'Release to production?', submitter: 'release-managers'
      }
    }
    stage('Deploy canary, then promote') {
      when { branch 'main' }
      agent { label 'k8s-prod' }      // separate, folder-scoped credentials
      steps {
        unstash 'digest'
        // Single quotes: Groovy must not interpolate secrets (Problem 2).
        withCredentials([string(credentialsId: 'prod-deploy-token', variable: 'TOKEN')]) {
          sh './scripts/deploy.sh "$(cat digest.txt)" canary'
          sh './scripts/canary-check.sh'   // business signals, written threshold
          sh './scripts/deploy.sh "$(cat digest.txt)" full'
          sh './scripts/release-record.sh "$(cat digest.txt)"'
        }
      }
    }
  }
  post {
    failure { echo 'Release stopped. Evidence kept; see release record.' }
  }
}
