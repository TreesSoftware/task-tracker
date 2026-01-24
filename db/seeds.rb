# Real Project Data Seed File
# This file contains actual project data from your portfolio
# Fields marked with # FUTURE: are not in current schema but can be added later

# Clear existing data
puts "Clearing existing data..."
Task.destroy_all
Project.destroy_all

puts "Creating real projects from portfolio..."

# =============================================================================
# 🟢 PRODUCTION & LIVE PROJECTS
# =============================================================================

# 1. maicemita-site - E-commerce Alfajores Site
maicemita = Project.create!(
  name: "maicemita-site",
  description: "E-commerce site for homemade alfajores de maicena. Built with Next.js 15, TypeScript, TailwindCSS. LIVE & DEPLOYED on Vercel."
  # FUTURE: tech_stack: "Next.js 15, TypeScript, TailwindCSS, Vercel"
  # FUTURE: phase: "Refactoring & Optimization"
  # FUTURE: completion_percentage: 95
  # FUTURE: status: "live"
  # FUTURE: live_url: "https://maicemita-site-p8nj28zae-sbafsks-projects.vercel.app"
  # FUTURE: last_updated: "2024-09-15"
)

Task.create!([
  {
    project: maicemita,
    title: "Payment Integration",
    description: "Integrate Stripe/PayPal for online payment processing",
    status: "todo",
    priority: 1,
    due_date: 30.days.from_now
  },
  {
    project: maicemita,
    title: "Order Management System",
    description: "Build admin dashboard for managing customer orders",
    status: "todo",
    priority: 2,
    due_date: 45.days.from_now
  },
  {
    project: maicemita,
    title: "Customer Reviews Feature",
    description: "Add customer reviews and ratings for products",
    status: "todo",
    priority: 3,
    due_date: 60.days.from_now
  },
  {
    project: maicemita,
    title: "SEO Optimization",
    description: "Optimize for local search and improve Google rankings",
    status: "in_progress",
    priority: 2,
    due_date: 15.days.from_now
  }
])

# 2. personal-site - Professional Portfolio
personal_site = Project.create!(
  name: "personal-site",
  description: "Professional portfolio and personal branding site. Showcases skills, experience, and projects. Built with Next.js 15, TypeScript, shadcn/ui."
  # FUTURE: tech_stack: "Next.js 15, TypeScript, shadcn/ui, TailwindCSS"
  # FUTURE: phase: "Enhanced Features & Polish"
  # FUTURE: completion_percentage: 98
  # FUTURE: status: "live"
  # FUTURE: live_url: "https://personal-site-lpwaqlv2j-sbafsks-projects.vercel.app"
  # FUTURE: last_updated: "2025-09-29"
)

Task.create!([
  {
    project: personal_site,
    title: "Anti-Spam Protection",
    description: "Implement rate limiting + CAPTCHA for contact form",
    status: "in_progress",
    priority: 1,
    due_date: 7.days.from_now
  },
  {
    project: personal_site,
    title: "Performance Monitoring",
    description: "Set up Core Web Vitals tracking and optimization",
    status: "in_progress",
    priority: 2,
    due_date: 10.days.from_now
  },
  {
    project: personal_site,
    title: "Vercel CI/CD Deployment",
    description: "Configure preview deployments and automated CI/CD pipeline",
    status: "todo",
    priority: 2,
    due_date: 17.days.from_now
  }
])

# =============================================================================
# 🟡 ACTIVE DEVELOPMENT PROJECTS
# =============================================================================

# 3. task-tracker - Project Management Rails App
task_tracker = Project.create!(
  name: "task-tracker",
  description: "Lightweight Rails task tracker for managing projects and tasks. Features: CRUD, filtering, sorting, JSON API, bulk operations with Solid Queue. 100% COMPLETE!"
  # FUTURE: tech_stack: "Rails 8.0, PostgreSQL, TailwindCSS, Solid Queue"
  # FUTURE: phase: "Complete - Testing & Polish"
  # FUTURE: completion_percentage: 100
  # FUTURE: status: "complete"
  # FUTURE: last_updated: "2025-12-04"
)

Task.create!([
  {
    project: task_tracker,
    title: "All Assignment Requirements Met",
    description: "Project and Task models, CRUD, filtering, sorting, API, tests all complete",
    status: "done",
    priority: 1,
    due_date: 4.days.ago
  },
  {
    project: task_tracker,
    title: "Deploy Real Project Data",
    description: "Import all real portfolio projects and tasks into the system",
    status: "in_progress",
    priority: 1,
    due_date: Date.today
  }
])

# 4. avent-properties - Property Booking Platform
avent = Project.create!(
  name: "avent-properties",
  description: "Property booking platform with tour reservations. Features: Apollo Server + Supabase, SOLID principles, validation builder pattern, repository pattern. Tour system 100% complete."
  # FUTURE: tech_stack: "Next.js 15, TypeScript, Apollo + Supabase, PostgreSQL"
  # FUTURE: phase: "Tour Reservation System Complete"
  # FUTURE: completion_percentage: 100 (for current phase)
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-01-15"
)

Task.create!([
  {
    project: avent,
    title: "Stripe Payment Integration",
    description: "Integrate Stripe for secure payment processing of tour deposits and full payments",
    status: "todo",
    priority: 1,
    due_date: 30.days.from_now
  },
  {
    project: avent,
    title: "Email Notification System",
    description: "Implement automated email notifications for bookings and confirmations",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: avent,
    title: "Calendar Management",
    description: "Add calendar view and availability checking for tours",
    status: "todo",
    priority: 2,
    due_date: 45.days.from_now
  },
  {
    project: avent,
    title: "Agent Dashboard Enhancement",
    description: "Enhance agent dashboard with real-time updates and analytics",
    status: "in_progress",
    priority: 2,
    due_date: 40.days.from_now
  }
])

# 5. linear-clone - Project Management Tool Clone
linear_clone = Project.create!(
  name: "linear-clone",
  description: "Linear project management tool clone. Phoenix/Elixir backend with GraphQL API, Next.js frontend. Currently in resurrection/upgrade phase."
  # FUTURE: tech_stack: "Phoenix/Elixir 1.7, LiveView, PostgreSQL, Absinthe GraphQL, Next.js"
  # FUTURE: phase: "Resurrection Planning"
  # FUTURE: completion_percentage: 10
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-09-05"
)

Task.create!([
  {
    project: linear_clone,
    title: "Upgrade Phoenix to 1.7",
    description: "Upgrade Phoenix generators and endpoint following 1.7 migration guides",
    status: "todo",
    priority: 1,
    due_date: 15.days.from_now
  },
  {
    project: linear_clone,
    title: "Migrate Asset Pipeline",
    description: "Migrate from esbuild to tailwind + assets.deploy",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: linear_clone,
    title: "Audit Dependencies",
    description: "Audit Absinthe/Plug versions for Phoenix 1.7 compatibility",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  },
  {
    project: linear_clone,
    title: "Complete GraphQL Integration",
    description: "Finalize backend GraphQL API integration",
    status: "todo",
    priority: 2,
    due_date: 45.days.from_now
  }
])

# 6. train-uy - Train Route Visualization
train_uy = Project.create!(
  name: "train-uy",
  description: "Train route visualization and booking platform for Uruguay. Next.js + Supabase. Currently in planning phase with database architecture work."
  # FUTURE: tech_stack: "Next.js 15, TypeScript, Supabase, PostgreSQL"
  # FUTURE: phase: "Planning & Architecture"
  # FUTURE: completion_percentage: 5
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-09-05"
)

Task.create!([
  {
    project: train_uy,
    title: "Finalize Architecture",
    description: "Finalize system architecture and MVP scope definition",
    status: "in_progress",
    priority: 1,
    due_date: 10.days.from_now
  },
  {
    project: train_uy,
    title: "Choose Backend Solution",
    description: "Decide between Supabase vs Firebase vs custom Node.js backend",
    status: "todo",
    priority: 1,
    due_date: 12.days.from_now
  },
  {
    project: train_uy,
    title: "Database Schema Design",
    description: "Define database schema and RBAC (Role-Based Access Control)",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: train_uy,
    title: "Integrate shadcn/ui",
    description: "Set up and integrate shadcn/ui component library",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  },
  {
    project: train_uy,
    title: "Prepare MVP Screens",
    description: "Design and implement MVP screens and routing structure",
    status: "todo",
    priority: 2,
    due_date: 55.days.from_now
  }
])

# 7. pomodoro - Flutter Pomodoro Timer
pomodoro = Project.create!(
  name: "pomodoro",
  description: "Flutter-based Pomodoro timer app for iOS and Android. Features: 25min focus timer, breaks, notifications, customization. MVP complete, ready for app store."
  # FUTURE: tech_stack: "Flutter 3.35.3, Dart 3.9.2"
  # FUTURE: phase: "MVP Complete"
  # FUTURE: completion_percentage: 80
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-01-05"
)

Task.create!([
  {
    project: pomodoro,
    title: "App Store Preparation",
    description: "Prepare app store listing, screenshots, and descriptions for iOS and Android",
    status: "in_progress",
    priority: 1,
    due_date: 10.days.from_now
  },
  {
    project: pomodoro,
    title: "Final Testing",
    description: "Complete final testing on multiple devices and OS versions",
    status: "in_progress",
    priority: 1,
    due_date: 7.days.from_now
  },
  {
    project: pomodoro,
    title: "App Icons & Screenshots",
    description: "Create professional app icons and store screenshots",
    status: "todo",
    priority: 2,
    due_date: 5.days.from_now
  },
  {
    project: pomodoro,
    title: "App Store Submission",
    description: "Submit app to iOS App Store and Google Play Store",
    status: "todo",
    priority: 1,
    due_date: 15.days.from_now
  }
])

# 8. supap-front - SUPAP Frontend
supap_front = Project.create!(
  name: "supap-front",
  description: "SUPAP (Sociedad Uruguaya de Psicoterapias Asistidas con Psicodélicos) frontend. Next.js 14 with Tailwind v4, comprehensive animation system implemented."
  # FUTURE: tech_stack: "Next.js 14, Tailwind v4, shadcn/ui, Radix UI"
  # FUTURE: phase: "UI/UX Enhancement + Animation System"
  # FUTURE: completion_percentage: 42
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-12-01"
)

Task.create!([
  {
    project: supap_front,
    title: "Brand Assets Integration",
    description: "Export and integrate SUPAP brand assets (logo, colors, fonts)",
    status: "in_progress",
    priority: 1,
    due_date: 8.days.from_now
  },
  {
    project: supap_front,
    title: "Spanish Content Population",
    description: "Populate all sections with Spanish content and translations",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: supap_front,
    title: "Accessibility Testing",
    description: "Run accessibility checks and ensure WCAG compliance",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  },
  {
    project: supap_front,
    title: "Mobile Responsiveness",
    description: "Test and optimize mobile responsiveness across devices",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  }
])

# 9. supap-back - SUPAP Backend API
supap_back = Project.create!(
  name: "supap-back",
  description: "SUPAP backend API. Spring Boot + PostgreSQL + JWT authentication. Currently in Phase 0: Documentation & Configuration Setup (90% complete)."
  # FUTURE: tech_stack: "Spring Boot, PostgreSQL, JWT, Flyway, JPA"
  # FUTURE: phase: "Phase 0 - Documentation & Configuration"
  # FUTURE: completion_percentage: 15
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-11-24"
)

Task.create!([
  {
    project: supap_back,
    title: "Complete Standards Documentation",
    description: "Finish SUPAP-specific standards and coding guidelines documentation",
    status: "in_progress",
    priority: 1,
    due_date: 5.days.from_now
  },
  {
    project: supap_back,
    title: "Create Java Package Structure",
    description: "Set up Java package structure for uy.supap domain",
    status: "todo",
    priority: 1,
    due_date: 10.days.from_now
  },
  {
    project: supap_back,
    title: "Implement User & Role Entities",
    description: "Create User and Role JPA entities with relationships",
    status: "todo",
    priority: 1,
    due_date: 15.days.from_now
  },
  {
    project: supap_back,
    title: "Configure Spring Security + JWT",
    description: "Set up Spring Security with JWT token authentication",
    status: "todo",
    priority: 1,
    due_date: 20.days.from_now
  },
  {
    project: supap_back,
    title: "Create Flyway Migrations",
    description: "Write initial Flyway migration scripts for database schema",
    status: "todo",
    priority: 2,
    due_date: 22.days.from_now
  }
])

# =============================================================================
# 🔵 PLANNING & EARLY STAGE PROJECTS
# =============================================================================

# 10. aldea-infinita - Community Platform
aldea = Project.create!(
  name: "aldea-infinita",
  description: "Community platform project. Next.js + Supabase (not configured yet). Early development stage focusing on project setup."
  # FUTURE: tech_stack: "Next.js, Supabase (planned), TypeScript"
  # FUTURE: phase: "Early Development - Project Setup"
  # FUTURE: completion_percentage: 15
  # FUTURE: status: "planning"
  # FUTURE: last_updated: "2025-11-03"
)

Task.create!([
  {
    project: aldea,
    title: "Brand Assets Setup",
    description: "Gather and integrate brand assets and design system",
    status: "todo",
    priority: 2,
    due_date: 30.days.from_now
  },
  {
    project: aldea,
    title: "Content Population",
    description: "Create and populate Spanish content for all sections",
    status: "todo",
    priority: 2,
    due_date: 45.days.from_now
  },
  {
    project: aldea,
    title: "Accessibility Review",
    description: "Conduct accessibility and responsiveness checks",
    status: "todo",
    priority: 3,
    due_date: 60.days.from_now
  }
])

# 11. creaciones-del-mago - Artist Portfolio
creaciones = Project.create!(
  name: "creaciones-del-mago",
  description: "Artist portfolio website. Next.js + TailwindCSS. UI enhancement and UX optimization phase (75% complete)."
  # FUTURE: tech_stack: "Next.js, TailwindCSS"
  # FUTURE: phase: "UI Enhancement & UX Optimization"
  # FUTURE: completion_percentage: 75
  # FUTURE: status: "planning"
  # FUTURE: last_updated: "2025-09-28"
)

Task.create!([
  {
    project: creaciones,
    title: "Performance Optimization",
    description: "Optimize images, lazy loading, and Core Web Vitals",
    status: "todo",
    priority: 2,
    due_date: 20.days.from_now
  },
  {
    project: creaciones,
    title: "Mobile Responsiveness Testing",
    description: "Test and fix mobile layout issues across devices",
    status: "todo",
    priority: 2,
    due_date: 25.days.from_now
  },
  {
    project: creaciones,
    title: "Accessibility Audit",
    description: "Run WCAG accessibility audit and implement fixes",
    status: "todo",
    priority: 3,
    due_date: 35.days.from_now
  }
])

# 12. trees-software/trees-landing - Company Landing Page
trees = Project.create!(
  name: "trees-software-landing",
  description: "Trees Software company landing page. Next.js 15 + TypeScript + TailwindCSS. Active development with 65% completion."
  # FUTURE: tech_stack: "Next.js 15, TypeScript, TailwindCSS"
  # FUTURE: phase: "Active Development"
  # FUTURE: completion_percentage: 65
  # FUTURE: status: "active_development"
  # FUTURE: last_updated: "2025-01-14"
)

Task.create!([
  {
    project: trees,
    title: "Coding Standards Implementation",
    description: "Implement and enforce coding standards across the codebase",
    status: "in_progress",
    priority: 2,
    due_date: 8.days.from_now
  },
  {
    project: trees,
    title: "UI Polish and Refinement",
    description: "Polish UI components and refine overall user experience",
    status: "todo",
    priority: 2,
    due_date: 15.days.from_now
  },
  {
    project: trees,
    title: "Testing and Deployment",
    description: "Set up testing infrastructure and deploy to production",
    status: "todo",
    priority: 1,
    due_date: 25.days.from_now
  }
])

# =============================================================================
# 🔧 MAINTENANCE / BACKLOG PROJECTS
# =============================================================================

# 13. scrappers/ML-props - Property Scraper
scrappers = Project.create!(
  name: "ML-props-scraper",
  description: "Web scraper for ML properties using Playwright. Maintenance mode."
  # FUTURE: tech_stack: "Playwright, Node.js"
  # FUTURE: status: "maintenance"
)

Task.create!([
  {
    project: scrappers,
    title: "Update Scraper Selectors",
    description: "Update CSS selectors if website structure changed",
    status: "todo",
    priority: 4,
    due_date: nil
  },
  {
    project: scrappers,
    title: "Add Error Handling",
    description: "Improve error handling and retry logic",
    status: "todo",
    priority: 4,
    due_date: nil
  }
])

# 14. AI Assistant Development Kit - Boilerplates Collection
aidk = Project.create!(
  name: "ai-assistant-development-kit",
  description: "Collection of boilerplate projects: Rails, Spring Boot, Next.js, Elixir, Flutter, Playwright scrapers. Reference architecture and starting points."
  # FUTURE: tech_stack: "Multiple (Rails, Spring Boot, Next.js, Elixir, Flutter, Playwright)"
  # FUTURE: status: "maintenance"
)

Task.create!([
  {
    project: aidk,
    title: "Update Rails Boilerplate",
    description: "Update Rails boilerplate to Rails 8.0",
    status: "todo",
    priority: 3,
    due_date: nil
  },
  {
    project: aidk,
    title: "Update Next.js Boilerplate",
    description: "Update Next.js boilerplate to Next.js 15",
    status: "todo",
    priority: 3,
    due_date: nil
  },
  {
    project: aidk,
    title: "Document All Boilerplates",
    description: "Create comprehensive documentation for each boilerplate",
    status: "todo",
    priority: 3,
    due_date: nil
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

puts "\n📁 Tasks per Project:"
Project.includes(:tasks).order(:name).each do |project|
  total = project.tasks.count
  incomplete = project.tasks.where.not(status: 'done').count
  done = project.tasks.where(status: 'done').count
  in_progress = project.tasks.where(status: 'in_progress').count

  status_icon = if done == total
    "✅"
  elsif in_progress > 0
    "🔄"
  else
    "📝"
  end

  puts "  #{status_icon} #{project.name}: #{total} total (#{incomplete} incomplete, #{done} done)"
end
puts "=" * 70
puts "\n💡 TIP: Run 'rails db:seed:replant' to reset and reload this data"
puts "=" * 70
