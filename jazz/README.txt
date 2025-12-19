(2025-12-01)
https://github.com/11cafe/jaaz

using Docker container for this. no need to clone code.  

but for reference, code is cloned in ~/workspace/AI/image/jazz
to be safe, I'm not running it directly on host computer, but created .venv for all other "AI/image" projects.

Used Grok AI to created docker files.

# Run
# 1. Development + hot reload (default)
docker compose up --build

# 2. Production mode (serves the pre-built dist/ – exactly like README)
MODE=prod docker compose up --build
