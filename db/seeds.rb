Project.destroy_all

Project.create!([
  {
    title: "Task Management System",
    description: "A full-featured task management system that allows users to create, assign, track, and manage tasks efficiently. Built with role-based access, status tracking, and a clean, responsive interface.",
    live_link: "https://task-assignment-7-qd1f.onrender.com",
    github_url: "https://github.com/IammHardy/Task-Assignment",
    screenshot_link: "taskflow.png"
  },
  {
    title: "AI Legal Chatbot",
    description: "An AI-powered legal chatbot designed to provide instant responses to legal-related questions. Built with natural language processing, a conversational UI, and backend logic for legal knowledge handling.",
    live_link: "https://legal-ai-chatbot-w6q6.onrender.com",
    github_url: "https://github.com/IammHardy/Legal-AI-Chatbot",
    screenshot_link: "LegalAI.png"
  },
  {
    title: "Multi-Vendor Restaurant Marketplace",
    description: "A multi-vendor marketplace web application for restaurants, allowing vendors to manage menus and orders while customers browse, order, and checkout seamlessly. Includes admin controls, vendor dashboards, and payment integration.",
    live_link: nil,
    github_url: "https://github.com/IammHardy/Multivendor-Marketplace-app-for-restaurants",
    screenshot_link: "marketplace.png"
  }
])

# Demo Services
Service.destroy_all
Service.create!([
  { title: "Website Redesign", description: "Modern, responsive redesigns for small businesses." },
  { title: "Shopify Store Setup", description: "Complete Shopify store setup for online sales." },
  { title: "Monthly Website Maintenance", description: "Updates, backups, and security management." }
])
