# Portfolio projects. These records are updated by title so running db:seed
# does not erase unrelated data or reset the services table.
projects = [
  {
    title: "FAAN Administrative Workflow & Document Management System",
    description: "An administrative workflow and document management system designed around FAAN-related processes. The project brings document storage and retrieval, meeting-minute preparation, memo processing, dispatch management and internal correspondence into a more structured workflow.",
    tools_used: nil,
    live_link: nil,
    github_url: nil,
    screenshot_link: nil
  },
  {
    title: "Multi-Vendor Restaurant Marketplace",
    description: "A multi-vendor marketplace web application for restaurants, designed around vendor, product/menu and order workflows with administrative oversight. The application is still being prepared for public deployment.",
    tools_used: nil,
    live_link: nil,
    github_url: "https://github.com/IammHardy/Multivendor-Marketplace-app-for-restaurants",
    screenshot_link: "marketplace.png"
  },
  {
    title: "Task Management System",
    description: "A task management application that supports task creation, assignment, status tracking and day-to-day task coordination through a responsive interface.",
    tools_used: nil,
    live_link: "https://task-assignment-7-qd1f.onrender.com",
    github_url: "https://github.com/IammHardy/Task-Assignment",
    screenshot_link: "taskflow.png"
  }
]

projects.each do |attributes|
  project = Project.find_or_initialize_by(title: attributes[:title])
  project.update!(attributes)
end

# Remove the project the owner asked to take out of the public portfolio.
Project.where(title: "AI Legal Chatbot").destroy_all
