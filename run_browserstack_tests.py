import subprocess
import sys

def run_robot(tags: str, browser_label: str):
    print(f"\n=== Running tests for {browser_label} (tag: {tags}) ===")
    cmd = ["robot", f"--include", tags, "tests/ui_tests.robot"]
    result = subprocess.run(cmd)
    if result.returncode != 0:
        sys.exit(result.returncode)

if __name__ == "__main__":
    # Chrome
    run_robot("chrome", "Chrome")

    # Firefox
    run_robot("firefox", "Firefox")

    # Safari
    run_robot("safari", "Safari")

    print("\nAll BrowserStack runs finished successfully.")
