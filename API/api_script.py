#!/usr/bin/env python3
"""
GitHub and JSONPlaceholder API demonstration.
Author: Shivam Negi
Roll Number: 2601010235
University: K.R. Mangalam University
"""

import json
import urllib.request
from pathlib import Path

OUTPUT_DIR = Path(__file__).resolve().parent
HEADERS = {"User-Agent": "ShivamNegi-Developer-Portfolio"}

def fetch_json(url):
    request = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(request, timeout=20) as response:
        print(f"HTTP Status: {response.status} - {response.reason}")
        return json.loads(response.read().decode("utf-8"))

def save_json(filename, data):
    path = OUTPUT_DIR / filename
    with path.open("w", encoding="utf-8") as file:
        json.dump(data, file, indent=4)
    print(f"Saved: {path.name}")

def main():
    print("Fetching GitHub profile...")
    profile = fetch_json(
        "https://api.github.com/users/shivamnegi-cloud"
    )
    save_json("github_profile.json", profile)

    print("\nFetching JSONPlaceholder posts...")
    posts = fetch_json(
        "https://jsonplaceholder.typicode.com/posts"
    )
    save_json("sample_posts.json", posts)

    print(f"\nGitHub public repositories: {profile.get('public_repos')}")
    print(f"JSONPlaceholder posts received: {len(posts)}")
    print("\nAPI demonstration completed successfully.")

if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"API request failed: {error}")
        raise SystemExit(1)
