#!/usr/bin/env python3
"""
Local CLI runner to test Azure Bicep synthesis and Orchestration Agent review locally.
"""

import subprocess
import os
import sys

def run_command(command, cwd=None):
    print(f"[Run] {command}")
    res = subprocess.run(command, shell=True, cwd=cwd, text=True, capture_output=True)
    if res.returncode != 0:
        print(f"[Error] Command failed with exit code {res.returncode}")
        print(res.stdout)
        print(res.stderr)
        return False
    print(res.stdout)
    return True

def main():
    print("=========================================================================")
    print("   Azure Organizational Trust Boundary Orchestration Agent Demo Runner")
    print("=========================================================================")

    python_exe = sys.executable
    target_bicep = sys.argv[1] if len(sys.argv) > 1 else os.path.join("bicep", "flawed-storage.bicep")

    print(f"\n[Executing Agent Reviewer on Bicep Target: {target_bicep}]...")
    if not run_command(f'"{python_exe}" agent/agent_reviewer.py "{target_bicep}"'):
        sys.exit(1)

    print("\n[Complete] Demo run finished successfully. See finding_comment.md for PR comment preview.")

if __name__ == "__main__":
    main()
