class PagesController < ApplicationController
  def home
    @projects = ordered_portfolio_projects.limit(3)
  end

  def about; end
  def contact; end

  def contact_submit
    contact_message = ContactMessage.new(
      name: params[:name],
      email: params[:email],
      message: params[:message]
    )

    if contact_message.save
      flash[:notice] = "Your message has been sent successfully."
    else
      flash[:alert] = "Please fill in all fields correctly."
    end

    redirect_to contact_path
  end

  private

  def ordered_portfolio_projects
    Project.where.not(title: "AI Legal Chatbot").order(
      Arel.sql("CASE title WHEN 'FAAN Administrative Workflow & Document Management System' THEN 1 WHEN 'Multi-Vendor Restaurant Marketplace' THEN 2 WHEN 'Task Management System' THEN 3 ELSE 4 END")
    )
  end
end
