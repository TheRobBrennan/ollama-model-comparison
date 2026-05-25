# Scenario 01 — Express Server

## Prompt

> Explain how a basic Express server works with an example.

## Models tested

| Model | Folder |
|---|---|
| `gpt-oss:20b` | `gpt-oss-20b/` |
| `gemma4:e2b` | `gemma4-e2b/` |

## Notes

### gpt-oss:20b
- **Duration:** 2m 3s
- **Code quality:** Clean, idiomatic — two routes (GET `/hello`, POST `/echo`), JSON middleware, proper `app.listen` with callback
- **Explanation quality:** Solid. Covered middleware, routing, listening, and response methods in a numbered breakdown
- **Accuracy:** Correct and runnable as-is

### gemma4:e2b
- **Duration:** 2m 30s
- **Code quality:** Clean and correct — three routes (`GET /`, `GET /api/greeting`, `POST /api/data`), JSON middleware, proper `app.listen`. POST route uses `res.status(201)` — more RESTful than gpt-oss
- **Explanation quality:** More thorough — full breakdown of server instance, routing, middleware, and request/response cycle before showing code, plus line-by-line explanation after
- **Accuracy:** Correct and runnable as-is

## Comparison

| | gpt-oss:20b | gemma4:e2b |
|---|---|---|
| **Duration** | 2m 3s | 2m 30s |
| **Routes** | `GET /hello`, `POST /echo` | `GET /`, `GET /api/greeting`, `POST /api/data` |
| **Explanation style** | Concise numbered summary after code | Detailed breakdown before and after code |
| **REST correctness** | Basic | Better — uses `res.status(201)` on POST |
| **Code runs as-is** | Yes (after `npm install express`) | Yes (after `npm install express`) |
| **Overall** | Tighter, faster | More thorough, slightly slower |
