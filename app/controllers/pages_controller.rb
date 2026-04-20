class PagesController < ApplicationController
  def home
  @projects = Project.all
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
  def contact_params
    params.require(:contact_message).permit(:name, :email, :message)
  end
end
