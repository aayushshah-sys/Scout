# Security rules

Scout holds information about minors. The biggest risk is showing one person another person's data. The code is public, so safety can never depend on people not seeing it.

## Every feature
- All data goes through one server-side layer, `src/server/`, which checks the person, their current role and the exact record on every request. Pages and components never query the database directly.
- Every table has Postgres row-level security as a second check. If the person is unknown, it returns nothing.
- The server never trusts a role, user ID or total sent by the browser.
- Tests try each action as the wrong student, club and nonprofit, and expect a refusal.
- The server and database both refuse self-approval, double approval and impossible hours. Every approval is logged with who and when.
- Queries are parameterized. User text is shown as plain text only.
- Logs contain record IDs, never messages, tokens or personal details.

## Specific areas
- **Login:** Cognito stores passwords. Admins need two-step login. Sessions expire.
- **Stand-in login:** Used only on a laptop with sample people. It must be impossible to turn on in the live site.
- **Limits:** Login, club codes, email sending and uploads all limit repeated attempts. Club codes are long, expire and can be turned off.
- **Uploads:** Storage is private. Check size and type, then re-encode and rename photos, which also removes hidden location data. Files open only through short-lived links after a permission check.
- **Outside services:** Scout calls only a fixed list, such as the EIN lookup.
- **Scout admin:** Can't be created from the website, always needs two-step login, and opens only reported chats. Opening private information needs a reason, which is logged.
- **Packages:** Use few, pin exact versions, keep install scripts off, and wait before using a brand-new release.
- **Keys:** Live keys stay in AWS. GitHub deploys with temporary access and no saved AWS key.

## Student data
- Collect as little as possible. Volunteers must be 13 or older and nonprofit managers 18 or older.
- Never ask for a home address, student ID, government ID or health information. Use ZIP code and city, never exact location.
- Birth date is collected only to know who is under 18. No other user sees it. Nonprofits see only whether someone is under 18.
- Student data is grouped by district, so a district's request to delete it can be done within 60 days.
- People can download and delete their data.
- Use only made-up people until every launch check passes.

## Before real students join
- [ ] Every rule here has a passing check on the test site
- [ ] An outside person has tried to break in, and serious problems are fixed
- [ ] A backup has been restored successfully
- [ ] The school has approved how Scout handles student data
- [ ] There is a written plan for a breach
