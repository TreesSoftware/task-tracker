# Real Project Data Seed File
# This file contains actual project data from ~/apps folder
# Last updated: January 2026 based on git history inspection

# Clear existing data
puts "Clearing existing data..."
Task.destroy_all
Project.destroy_all

puts "Creating real projects from ~/apps portfolio..."

# =============================================================================
# 🟢 RECENTLY ACTIVE (commits within last 2 months)
# =============================================================================

# 1. am - Affiliate Marketing Platform (NEW!)
am = Project.create!(
  name: "am",
  description: "Developer Tools Affiliate Marketing Platform. Rails 8 platform for performance-based affiliate marketing. Focus on developer tools, SaaS, APIs, hosting. Last active: 7 weeks ago."
)

Task.create!([
  {
    project: am,
    title: "Set up affiliate tracking system",
    description: "Implement custom affiliate link tracking and attribution",
    status: "in_progress",
    priority: 1,
    due_date: 14.days.from_now
  },
  {
    project: am,
    title: "Content automation pipeline",
    description: "Build automated content distribution for SEO",
    status: "todo",
    priority: 1,
    due_date: 30.days.from_now
  },
  {
    project: am,
    title: "Analytics dashboard",
    description: "Create dashboard for tracking commissions and conversions",
    status: "todo",
    priority: 2,
    due_date: 45.days.from_now
  }
])

# 2. supap-front - SUPAP Frontend (7 weeks ago)
supap_front = Project.create!(
  name: "supap-front",
  description: "SUPAP (Sociedad Uruguaya de Psicoterapias Asistidas con Psicodélicos) frontend. Next.js 14.2.25 + Tailwind v4. Animation system implemented. Last active: 7 weeks ago."
)

Task.create!([
  {
    project: supap_front,
    title: "Merge branding assets branch",
    description: "Complete and merge feat/update-branding-assets branch",
    status: "in_progress",
    priority: 1,
    due_date: 7.days.from_now
  },
  {
    project: supap_front,
    title: "Spanish content population",
    description: "Populate all sections with Spanish content",
    status: "todo",
    priority: 1,
    due_date: 21.days.from_now
  },
  {
    project: supap_front,
    title: "Accessibility audit",
    description: "WCAG compliance check and fixes",
    status: "todo",
    priority: 2,
    due_date: 30.days.from_now
  }
])

# 3. supap-back - SUPAP Backend (8 weeks ago)
supap_back = Project.create!(
  name: "supap-back",
  description: "SUPAP backend API. Spring Boot + PostgreSQL + JWT. Currently on phase-6 branch. Last active: 8 weeks ago."
)

Task.create!([
  {
    project: supap_back,
    title: "Complete phase-6",
    description: "Finish and merge phase-6 branch work",
    status: "in_progress",
    priority: 1,
    due_date: 10.days.from_now
  },
  {
    project: supap_back,
    title: "JWT authentication",
    description: "Configure Spring Security with JWT tokens",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: supap_back,
    title: "Flyway migrations",
    description: "Create initial database migration scripts",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  }
])

# 4. creaciones-del-mago - Artist Portfolio (7 weeks ago)
creaciones = Project.create!(
  name: "creaciones-del-mago",
  description: "Artist portfolio website. Next.js 15 canary + TailwindCSS. Recently fixed Next.js 15 compatibility. Last active: 7 weeks ago."
)

Task.create!([
  {
    project: creaciones,
    title: "Stabilize Next.js 15",
    description: "Move from canary to stable Next.js 15 release",
    status: "todo",
    priority: 2,
    due_date: 14.days.from_now
  },
  {
    project: creaciones,
    title: "Performance optimization",
    description: "Image optimization and Core Web Vitals improvements",
    status: "todo",
    priority: 2,
    due_date: 21.days.from_now
  },
  {
    project: creaciones,
    title: "Deploy to production",
    description: "Final testing and production deployment",
    status: "todo",
    priority: 1,
    due_date: 30.days.from_now
  }
])

# 5. personal-site - Professional Portfolio (8 weeks ago)
personal_site = Project.create!(
  name: "personal-site",
  description: "Professional portfolio with crystal glass UI. Next.js (latest) + TypeScript + shadcn/ui. Theme support and performance optimization done. Last active: 8 weeks ago."
)

Task.create!([
  {
    project: personal_site,
    title: "Anti-spam protection",
    description: "Implement rate limiting + CAPTCHA for contact form",
    status: "todo",
    priority: 2,
    due_date: 14.days.from_now
  },
  {
    project: personal_site,
    title: "Update portfolio projects",
    description: "Add recent projects to portfolio section",
    status: "todo",
    priority: 2,
    due_date: 21.days.from_now
  }
])

# 6. ai-assistant-development-kit (7 weeks ago)
aidk = Project.create!(
  name: "ai-assistant-development-kit",
  description: "Collection of boilerplate projects: Rails, Spring Boot, Next.js, Elixir, Flutter, Playwright. Recently added Java Spring Boot boilerplate. Last active: 7 weeks ago."
)

Task.create!([
  {
    project: aidk,
    title: "Update Rails boilerplate to 8.0",
    description: "Upgrade Rails template to Rails 8.0 with Solid Queue",
    status: "todo",
    priority: 3,
    due_date: nil
  },
  {
    project: aidk,
    title: "Document all boilerplates",
    description: "Create comprehensive README for each boilerplate",
    status: "todo",
    priority: 3,
    due_date: nil
  }
])

# =============================================================================
# 🟡 PAUSED PROJECTS (3-5 months inactive)
# =============================================================================

# 7. maicemita-site - E-commerce (4 months ago)
maicemita = Project.create!(
  name: "maicemita-site",
  description: "E-commerce for homemade alfajores. Next.js 15 + TypeScript + TailwindCSS. Phase 1 refactoring complete. PAUSED - Last active: 4 months ago."
)

Task.create!([
  {
    project: maicemita,
    title: "Payment integration",
    description: "Integrate Stripe/PayPal for payments",
    status: "todo",
    priority: 1,
    due_date: nil
  },
  {
    project: maicemita,
    title: "Order management system",
    description: "Build admin dashboard for orders",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 8. avent-properties - Property Platform (5 months ago)
avent = Project.create!(
  name: "avent-properties",
  description: "Property booking platform with tour reservations. Next.js 15.2.4 + Apollo + Supabase. Tour system complete. PAUSED - Last active: 5 months ago."
)

Task.create!([
  {
    project: avent,
    title: "Stripe payment integration",
    description: "Add payment processing for tour deposits",
    status: "todo",
    priority: 1,
    due_date: nil
  },
  {
    project: avent,
    title: "Email notifications",
    description: "Automated booking confirmations",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 9. train-uy - Train Visualization (5 months ago)
train_uy = Project.create!(
  name: "train-uy",
  description: "Train route visualization for Uruguay. Next.js 15.2.4 + Supabase. Fixed RSC webpack issues. PAUSED - Last active: 5 months ago."
)

Task.create!([
  {
    project: train_uy,
    title: "Database schema design",
    description: "Define schema for routes, stations, schedules",
    status: "todo",
    priority: 1,
    due_date: nil
  },
  {
    project: train_uy,
    title: "Map visualization",
    description: "Implement interactive route map",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 10. pomodoro - Flutter Timer (5 months ago)
pomodoro = Project.create!(
  name: "pomodoro",
  description: "Flutter Pomodoro timer app for iOS/Android. MVP complete. PAUSED - Last active: 5 months ago."
)

Task.create!([
  {
    project: pomodoro,
    title: "App store submission",
    description: "Submit to iOS App Store and Google Play",
    status: "todo",
    priority: 1,
    due_date: nil
  },
  {
    project: pomodoro,
    title: "Marketing assets",
    description: "Create app icons and store screenshots",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 11. linear-clone - Project Management (5 months ago)
linear_clone = Project.create!(
  name: "linear-clone",
  description: "Linear PM tool clone. Phoenix/Elixir + GraphQL + Next.js frontend. Added docs and setup guides. PAUSED - Last active: 5 months ago."
)

Task.create!([
  {
    project: linear_clone,
    title: "Upgrade Phoenix to 1.7",
    description: "Follow Phoenix 1.7 migration guide",
    status: "todo",
    priority: 2,
    due_date: nil
  },
  {
    project: linear_clone,
    title: "Complete GraphQL API",
    description: "Finish backend Absinthe GraphQL implementation",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 12. trees-software-landing (4 months ago)
trees = Project.create!(
  name: "trees-software-landing",
  description: "Trees Software company landing page. Next.js 14.2.25 + TypeScript + TailwindCSS. Docs and AI tooling added. PAUSED - Last active: 4 months ago."
)

Task.create!([
  {
    project: trees,
    title: "UI polish",
    description: "Final UI refinements and animations",
    status: "todo",
    priority: 2,
    due_date: nil
  },
  {
    project: trees,
    title: "Production deployment",
    description: "Deploy to production environment",
    status: "todo",
    priority: 1,
    due_date: nil
  }
])

# =============================================================================
# 🔵 EARLY STAGE / MINIMAL ACTIVITY
# =============================================================================

# 13. aldea-infinita - Community Platform (no git history)
aldea = Project.create!(
  name: "aldea-infinita",
  description: "Community platform project. Next.js 16 + Supabase (planned). Early stage - just initialized."
)

Task.create!([
  {
    project: aldea,
    title: "Initial project setup",
    description: "Configure project structure and dependencies",
    status: "todo",
    priority: 2,
    due_date: nil
  },
  {
    project: aldea,
    title: "Define MVP scope",
    description: "Document core features for MVP",
    status: "todo",
    priority: 2,
    due_date: nil
  }
])

# 14. ML-props-scraper - Property Scraper
scrappers = Project.create!(
  name: "ML-props-scraper",
  description: "Web scraper for ML properties using Playwright. Maintenance mode."
)

Task.create!([
  {
    project: scrappers,
    title: "Update selectors",
    description: "Update CSS selectors if site structure changed",
    status: "todo",
    priority: 4,
    due_date: nil
  }
])

# =============================================================================
# 🟢 THIS PROJECT - task-tracker
# =============================================================================

task_tracker = Project.create!(
  name: "task-tracker",
  description: "Rails 8 task management app. CRUD, filtering, sorting, JSON API, Solid Queue. Docker deployment added. THIS PROJECT - actively maintained."
)

Task.create!([
  {
    project: task_tracker,
    title: "Core features complete",
    description: "All assignment requirements met: models, CRUD, filtering, API, tests",
    status: "done",
    priority: 1,
    due_date: 4.days.ago
  },
  {
    project: task_tracker,
    title: "Docker deployment",
    description: "Local Docker deployment with docker-compose",
    status: "done",
    priority: 1,
    due_date: Date.today
  },
  {
    project: task_tracker,
    title: "Render deployment fix",
    description: "Fix preDeployCommand for Render.com",
    status: "done",
    priority: 1,
    due_date: Date.today
  },
  {
    project: task_tracker,
    title: "Import real project data",
    description: "Populate with actual portfolio projects from ~/apps",
    status: "in_progress",
    priority: 1,
    due_date: Date.today
  }
])

# =============================================================================
# SUMMARY STATISTICS
# =============================================================================

puts "\n" + "=" * 70
puts "🎉 REAL PROJECT DATA IMPORTED SUCCESSFULLY!"
puts "=" * 70
puts "📊 Statistics:"
puts "  Projects: #{Project.count}"
puts "  Tasks: #{Task.count}"
puts "\n📋 Task Breakdown:"
puts "  ✅ Done: #{Task.where(status: 'done').count}"
puts "  🔄 In Progress: #{Task.where(status: 'in_progress').count}"
puts "  📝 Todo: #{Task.where(status: 'todo').count}"
puts "\n⚠️  Overdue Tasks: #{Task.overdue.count}"
puts "\n🎯 Priority Distribution:"
(1..5).each do |priority|
  count = Task.where(priority: priority).count
  priority_label = case priority
  when 1 then "🔴 Critical"
  when 2 then "🟠 High"
  when 3 then "🟡 Medium"
  when 4 then "🟢 Low"
  when 5 then "⚪ Very Low"
  end
  puts "  #{priority_label}: #{count}"
end

puts "\n📁 Projects by Activity Status:"
puts "\n🟢 RECENTLY ACTIVE (last 2 months):"
%w[am supap-front supap-back creaciones-del-mago personal-site ai-assistant-development-kit].each do |name|
  p = Project.find_by(name: name)
  puts "  • #{p.name}: #{p.tasks.count} tasks" if p
end

puts "\n🟡 PAUSED (3-5 months):"
%w[maicemita-site avent-properties train-uy pomodoro linear-clone trees-software-landing].each do |name|
  p = Project.find_by(name: name)
  puts "  • #{p.name}: #{p.tasks.count} tasks" if p
end

puts "\n🔵 EARLY STAGE / MAINTENANCE:"
%w[aldea-infinita ML-props-scraper].each do |name|
  p = Project.find_by(name: name)
  puts "  • #{p.name}: #{p.tasks.count} tasks" if p
end

puts "\n🟢 THIS PROJECT:"
p = Project.find_by(name: "task-tracker")
puts "  • #{p.name}: #{p.tasks.count} tasks (#{p.tasks.where(status: 'done').count} done)" if p

puts "=" * 70
puts "\n💡 TIP: Run 'rails db:seed:replant' to reset and reload this data"
puts "=" * 70
