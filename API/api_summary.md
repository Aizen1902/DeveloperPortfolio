# REST API Integration & JSON Parsing Summary

**Student:** Yash Sharma  
**Roll Number:** 2601730495  
**Course:** B.Tech CSE (2026–2029), K.R. Mangalam University (KRMU)

---

## 1. Data Retrieved Using `curl`

Both JSON files in this directory contain **actual live HTTP responses** fetched using `curl`:

1. **GitHub User Profile API**  
   - **Endpoint:** `https://api.github.com/users/Aizen1902`  
   - **Command:** `curl -sS -f -H "User-Agent: DeveloperPortfolio-Capstone" "https://api.github.com/users/Aizen1902" -o API/github_profile.json`  
   - **HTTP Status Observed:** `200 OK`

2. **JSONPlaceholder Sample Posts API**  
   - **Endpoint:** `https://jsonplaceholder.typicode.com/posts`  
   - **Command:** `curl -sS -f "https://jsonplaceholder.typicode.com/posts" -o API/sample_posts.json`  
   - **HTTP Status Observed:** `200 OK`

---

## 2. Extracted GitHub Profile Fields (`API/github_profile.json`)

> **Verification Note:** These values were parsed directly from the saved `API/github_profile.json` file. On Windows without `jq` installed, values were verified with PowerShell `ConvertFrom-Json`; equivalent `jq` commands for Linux/macOS are documented in Section 4.

| Field | JSON Key | Extracted Value |
| :--- | :--- | :--- |
| **Name** | `.name` | `null` *(Display name not yet set on GitHub; handle is `Aizen1902`)* |
| **Username (Login)** | `.login` | `Aizen1902` |
| **Public Repositories** | `.public_repos` | `4` |
| **Followers** | `.followers` | `0` |
| **Account Creation Date** | `.created_at` | `2026-11-25T13:45:07Z` |
| **Profile URL** | `.html_url` | `https://github.com/Aizen1902` |

### Sample Summary from `API/sample_posts.json`
- **Total Records:** `100` posts
- **First Post (`id: 1`, `userId: 1`):** `"sunt aut facere repellat provident occaecati excepturi optio reprehenderit"`

---

## 3. REST API & HTTP Status Code Concepts

### What is a REST API?
A **REST (Representational State Transfer) API** is an architectural style for web services that lets client applications communicate with servers over standard HTTP/HTTPS protocols.
- **Resources & URLs:** Data entities (such as a GitHub user or a list of blog posts) are exposed as resources at predictable URLs (e.g., `/users/Aizen1902`, `/posts`).
- **Standard HTTP Methods:** Clients interact with resources using standard verbs: `GET` (read), `POST` (create), `PUT`/`PATCH` (update), and `DELETE` (remove).
- **Stateless Communication:** Each request carries all the information needed to process it (URL, headers, parameters), so the server does not depend on stored session state between calls.
- **Structured Payloads:** Modern REST APIs typically exchange lightweight, human-readable **JSON (JavaScript Object Notation)** data.

### HTTP Status Code `200` (`200 OK`)
- Indicates that the HTTP request **succeeded** and the server returned the requested resource in the response body.
- Both `https://api.github.com/users/Aizen1902` and `https://jsonplaceholder.typicode.com/posts` returned `HTTP/1.1 200 OK` with `Content-Type: application/json; charset=utf-8`.

### HTTP Status Code `404` (`404 Not Found`)
- Indicates that the client successfully reached the server, **but the requested resource or endpoint does not exist** at that URL (for example, requesting `https://api.github.com/users/nonexistent_user_123456789` or a misspelled endpoint like `/postss`).
- Useful in scripts (`curl -f` or checking status codes) to detect broken links, invalid usernames, or missing API endpoints rather than treating an error payload as valid data.

---

## 4. `jq` Commands & Filters Explained

`jq` is a lightweight command-line JSON processor used in Linux/Unix shell workflows to slice, filter, and format JSON responses.

### Extracting Required GitHub Fields
```bash
jq '{
  name: (.name // "Not set on profile"),
  login: .login,
  public_repos: .public_repos,
  followers: .followers,
  created_at: .created_at
}' API/github_profile.json
```

**How each `jq` filter works:**
- `{ ... }` — **Object construction**: builds a clean JSON object containing only the selected keys instead of printing all 30+ fields from GitHub's response.
- `.name // "Not set on profile"` — **Alternative operator (`//`)**: returns `.name` if non-null/non-false, or falls back to `"Not set on profile"` when `.name` is `null`.
- `.public_repos`, `.followers`, `.created_at` — **Object identifier-index filters**: extract the exact scalar values at those top-level keys.

### Inspecting `API/sample_posts.json`
```bash
# Count total posts in the JSON array
jq 'length' API/sample_posts.json

# Extract id, userId, and title for the first 3 posts
jq '.[0:3] | .[] | {id, userId, title}' API/sample_posts.json
```

**How these filters work:**
- `length` — Returns the number of elements in the top-level JSON array (`100`).
- `.[0:3]` — **Array slice**: selects the first three objects (indices `0`, `1`, `2`).
- `|` — **Pipe operator**: passes the output of the left filter as input to the right filter.
- `.[]` — **Array value iterator**: unpacks each element of the sliced array so `{id, userId, title}` formats each post individually.
