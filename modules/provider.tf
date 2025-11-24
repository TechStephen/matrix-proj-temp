provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Application         = "pipeline-proj"
      BusinessContext     = var.business_context
      Environment         = var.environment
      GitlabProjectPath   = "/gitlab-tfworkspaces-pipeline"
      Owner               = "SS"
      Project             = "tfworkspaces-pipeline"
      SourceGitlabProject = "gitlab-tfworkspaces-pipeline"
      terraform_managed   = "true"
    }
  }
}
