# app/services/jira/create_epic_service.rb

module Jira
  class CreateEpicService
    include HTTParty

    def initialize(project_key:, summary:, description:)
      @project_key = project_key
      @summary = summary
      @description = description
    end

    def call
      response = self.class.post(
        "#{base_url}/rest/api/3/issue",
        headers: headers,
        body: payload.to_json
      )

      handle_response(response)
    end

    private

    def base_url
      "https://#{JiraConfig.domain}.atlassian.net"
    end

    def headers
      {
        "Authorization" => "Basic #{encoded_credentials}",
        "Content-Type" => "application/json"
      }
    end

    def encoded_credentials
      Base64.strict_encode64("#{JiraConfig.email}:#{JiraConfig.api_token}")
    end

    def payload
    {
        fields: {
        project: { key: @project_key },
        summary: @summary,
        description: adf_description,
        issuetype: { id: "10001" }
        }
    }
    end

    def adf_description
    {
        type: "doc",
        version: 1,
        content: [
        {
            type: "paragraph",
            content: [
            {
                type: "text",
                text: @description
            }
            ]
        }
        ]
    }
    end

    def handle_response(response)
      if response.code == 201
        { success: true, issue_key: response.parsed_response["key"] }
      else
        { success: false, error: response.parsed_response }
      end
    end
  end
end