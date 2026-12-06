# API Interaction Summary

## 1. What is a REST API?

A REST API allows two applications to communicate with each other over the internet. It uses HTTP methods to request and exchange data, usually in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat` reads the JSON file.
- `jq` processes and filters JSON data.
- `.name` displays the GitHub name.
- `.public_repos` displays the number of public repositories.
- `.followers` displays the number of followers.
- `.created_at` displays the account creation date.