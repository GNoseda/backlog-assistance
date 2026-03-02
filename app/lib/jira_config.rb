class JiraConfig
  def self.domain
    ENV["JIRA_DOMAIN"]
  end

  def self.email
    ENV["JIRA_EMAIL"]
  end

  def self.api_token
    ENV["JIRA_API_TOKEN"]
  end
end