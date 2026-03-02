# app/controllers/epic_drafts_controller.rb

class EpicDraftsController < ApplicationController
  before_action :set_project
  before_action :set_epic_draft, only: [:show, :send_to_jira]

  def new
    @epic_draft = @project.epic_drafts.new
  end

  def create
    @epic_draft = @project.epic_drafts.new(epic_draft_params)

    if @epic_draft.save
      redirect_to [@project, @epic_draft]
    else
      render :new
    end
  end

  def show
  end

  def send_to_jira
    result = Jira::CreateEpicService.new(
      project_key: @project.jira_project_key,
      summary: @epic_draft.summary,
      description: @epic_draft.description
    ).call

    if result[:success]
      @epic_draft.update(jira_issue_key: result[:issue_key])
      redirect_to [@project, @epic_draft], notice: "Epic creada en Jira: #{result[:issue_key]}"
    else
      redirect_to [@project, @epic_draft], alert: "Error al crear en Jira"
    end
  end

  def update
    @epic_draft = @project.epic_drafts.find(params[:id])

    if @epic_draft.update(epic_draft_params)
      redirect_to [@project, @epic_draft]
    else
      render :show
    end
  end

  private

  def set_project
    @project = Project.find(params[:project_id])
  end

  def set_epic_draft
    @epic_draft = @project.epic_drafts.find(params[:id])
  end

  def epic_draft_params
    params.require(:epic_draft).permit(:summary, :description)
  end
end