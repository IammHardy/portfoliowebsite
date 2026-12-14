class ProjectsController < ApplicationController
  def index
    @projects = Project.where.not(title: "AI Legal Chatbot").order(
      Arel.sql("CASE title WHEN 'FAAN Administrative Workflow & Document Management System' THEN 1 WHEN 'Multi-Vendor Restaurant Marketplace' THEN 2 WHEN 'Task Management System' THEN 3 ELSE 4 END")
    )
  end

  def show
    @project = Project.find(params[:id])
    raise ActiveRecord::RecordNotFound if @project.title == "AI Legal Chatbot"
  end
end
