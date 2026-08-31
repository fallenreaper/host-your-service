# Host Your service

Software as a Service. This Application is set up as a means to stand up and Alliance Auth, an EveOnline Tool. The purpose is to create a website and means to manage hosting for Alliance Auth for customers to host on their own isolated Cloud Infrastructure. The goal is to provide a Low-Cost, Tier based system for Corporate and Alliance heads to hand off the Ecosystem of Alliance Auth to a hosted system. The costs will be predefined based on tiers.

The hardest part about managing a Corp or an Alliance is the infrastructure it is hosted on. We want to provide the means to make this more of a Software as a Service through hosted solutions. That way, each Corporation is on equal footing for managing their members without relying on internal teams to manage infrastructure. Instead, this acts as a 1-stop shop for your technical team to handle resources and requirements.

## Goals

I wish create a dynamic means to charge and provide isolated resources to customers to stand up and manage their own infrastructure.

- Each Customer will be provided an isolated system with its own database and frontend to enable isolation.

## Tasks

- [ ] Terraform to stand up Machines that match specs needed for tiers requested
  - [ ] Set up Instance with Dynamic constraints
  - [ ] Establish Log management with a retention period of 7 days.
- [ ] Configuration of a Stood up Machine with Alliance Auth
  - [ ] Stand Up Alliance Auth
  - [ ] Manage configuration
  - [ ] (optional) SSH
  - [ ] (optional) Tailscale
  - [ ] (optional) Grafana access
- [ ] Ansible to manage system upgrading to keep systems up to Date
  - [ ] Iterate through machines regularly to manage and ugprade packages
- [ ] Web Application ( Full Stanck and Postgres )
  - [ ] Set up accounts
  - [ ] Stand up a system with configuration
  - [ ] Payment mechanism
  - [ ] Management Interface
    - [ ] Adjust Tiers as well as observability.
  - [ ] Posthog
  - [ ] Sentry.IO
