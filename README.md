# Yusuf Abdulhadi — Developer Portfolio

A personal portfolio built with Ruby on Rails, Tailwind CSS and PostgreSQL. It presents selected software projects, technical capabilities and contact information.

## Featured projects

- **FAAN Administrative Workflow & Document Management System** — a project focused on document storage and retrieval, meeting-minute preparation, memo processing, dispatch management and internal correspondence for FAAN-related administrative workflows. The portfolio entry describes the project and does not claim official FAAN deployment or adoption.
- **Multi-Vendor Restaurant Marketplace** — a marketplace application organised around restaurant vendors, menus/products, customer orders and administrative oversight. Public deployment is still in progress.
- **Task Management System** — a task application for creating, assigning and tracking work.

## Tech stack

- Ruby on Rails 8
- PostgreSQL
- Tailwind CSS
- JavaScript, Turbo and Stimulus-compatible Rails frontend

## Local setup

1. Install the Ruby version specified in `.ruby-version`, PostgreSQL and the JavaScript runtime/package manager required by the project.
2. Install Ruby dependencies with `bundle install`.
3. Install JavaScript dependencies with `npm install`.
4. Prepare the database with `bin/rails db:prepare`.
5. Load/update portfolio project records with `bin/rails db:seed`.
6. Start the development server with `bin/dev`.

## Portfolio content

Project records are maintained in `db/seeds.rb`. Running `bin/rails db:seed` updates the three portfolio projects by title and removes the retired AI Legal Chatbot entry. It does not reset the services table.

## Contact

- Email: Yusufabdulhadi567@gmail.com
- GitHub: https://github.com/IammHardy
- LinkedIn: https://linkedin.com/in/yusuf-abdulhadi-13b799242
