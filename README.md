# Redmine Plugin Gem Checker

This repository provides a **simple script** to help Redmine developers automatically check and install gem dependencies for **custom plugins**. It is designed to make your Redmine Docker environment stable by ensuring all plugin gem requirements are satisfied.

---

## Features

- Scans all plugins in `plugins/` for `Gemfile`s.
- Installs missing or outdated gems for each plugin.
- Alerts when a gem is missing or needs updating.
- Works in **Dockerized Redmine environments** or on a local development setup.

---

## Prerequisites

- **Redmine source code** cloned locally (e.g., in `./redmine`).
- **Docker & Docker Compose** installed if using a containerized Redmine.
- **Ruby & Bundler** installed for local runs (optional if using Docker).

---

## Installation

1. Clone this repository or copy the script to your Redmine project:

```bash
git clone <your-repo-url> redmine-plugin-gem-checker
cd redmine-plugin-gem-checker
```

2. Make the script executable:

```bash
chmod +x scripts/fix_plugin_gems.sh
```

3. Place it inside your Redmine project, for example:

```
redmine/
├─ plugins/
├─ scripts/
│  └─ fix_plugin_gems.sh
└─ Gemfile
```

---

## Usage

### Option 1: Run locally (if Ruby & Bundler are installed)

```bash
cd redmine
./scripts/fix_plugin_gems.sh
```

### Option 2: Run inside Docker

```bash
docker-compose run --rm redmine bash -c "./scripts/fix_plugin_gems.sh"
```

This will:

- Detect all plugins with Gemfiles.
- Attempt to install required gems.
- Print warnings for any missing or outdated gems.

---

## Notes

- The script **does not modify Redmine core gems**, only plugin-specific gems.
- For gems that are removed from RubyGems (like `bigdecimal 3.2.3`), you may need to manually run:

```bash
bundle update --gemfile=plugins/<plugin_name>/Gemfile
```

- Designed for **development mode** (`RAILS_ENV=development`). Production setups may require adjusting `bundle install` options.

---

## Contribution

- Feel free to **fork** this repository and submit pull requests.
- Suggestions for **automatic Gemfile updates** or integration with CI/CD pipelines are welcome.

---

## License

MIT License – free for personal or commercial use.

