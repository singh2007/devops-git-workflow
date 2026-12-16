"""Pre-deployment configuration and readiness checker."""

from pathlib import Path
import os
import sys


def check_required_files(base_dir: Path) -> list[str]:
    required = [
        base_dir / "README.md",
        base_dir / ".gitignore",
        base_dir / "config" / "app.env.example",
        base_dir / "scripts" / "system_health.sh",
        base_dir / "docs" / "WORKFLOW.md",
    ]
    return [str(p.relative_to(base_dir)) for p in required if not p.exists()]


def main() -> int:
    repo_root = Path(__file__).resolve().parent.parent
    missing = check_required_files(repo_root)

    if missing:
        print("FAIL: Missing required project files:")
        for item in missing:
            print(f"  - {item}")
        return 1

    env_mode = os.getenv("DEPLOY_ENV", "staging")
    print(f"PASS: All required files present. Ready for '{env_mode}' release check.")
    return 0


if __name__ == "__main__":
    sys.exit(main())