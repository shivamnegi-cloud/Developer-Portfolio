# API Integration Summary

**Author:** Shivam Negi  
**Roll Number:** 2601010235  
**University:** K.R. Mangalam University

## REST API

A REST API allows applications to communicate over HTTP using endpoints and methods such as GET. In this project, Python sends GET requests to the GitHub Users API and JSONPlaceholder Posts API and saves the returned JSON data locally.

## HTTP Status Codes

- **200 OK:** The request succeeded and the server returned the requested data.
- **404 Not Found:** The requested resource or endpoint could not be found.

Both API requests in this project returned HTTP 200 OK.

## jq Demonstration

The following command extracts selected fields from the GitHub profile:

    jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json

- `.` represents the current JSON object.
- `.name`, `.public_repos`, `.followers`, and `.created_at` access individual fields.
- `{...}` creates a new object containing the selected fields.
- `length` counts the elements in a JSON array.

## Project Files

- `api_script.py` — fetches data from both APIs.
- `github_profile.json` — GitHub profile response.
- `sample_posts.json` — JSONPlaceholder posts response.
- `response.json` — API results summary.
