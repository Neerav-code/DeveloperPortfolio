# API Interaction Summary

## What is a REST API?

A REST API allows applications to communicate and exchange data over HTTP. It uses methods such as GET to retrieve information from servers.

## HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource or URL could not be found.

## jq Filter

Command used:

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `.name` – Extracts the GitHub user's name.
- `.public_repos` – Extracts the number of public repositories.
- `.followers` – Extracts the follower count.
- `.created_at` – Extracts the account creation date.

## APIs Used

1. GitHub REST API – Retrieved my GitHub profile information.
2. JSONPlaceholder API – Retrieved 100 sample posts in JSON format.
