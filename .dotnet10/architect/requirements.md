# Product Requirements Document: Break Room Inventory & Request Management System
**Version:** 1.0  
**Status:** Draft  
**Product Owner:** TBD  
**Last Updated:** April 2026  

---

## 1. Product Overview

This document defines requirements for an internal Break Room Inventory and Request Management System (BRIMS) for a mid-sized technology company with approximately 300 employees across two office locations. The system is a Web App intended to replace a combination of informal Slack messages, a shared spreadsheet, and a sticky-note-on-the-fridge approach to managing break room supplies.

The system allows employees to see what is currently stocked in each break room, request restocking of specific items, propose and vote on new items to add to the rotation, and participate in periodic votes on rotating selections such as the office kegerator tap. Break room coordinators and office managers use the system to action requests, manage the approved item catalog, and track spend against a configurable budget.

---

## 2. Business Goals

- Give every employee visibility into current break room inventory and pending requests without needing to ask anyone.
- Reduce the coordinator's overhead by consolidating all restocking requests, votes, and purchasing history into a single tool.
- Ensure popular items do not run out before the next scheduled restock by surfacing low-stock alerts early.
- Create a fair, transparent process for rotating selections (kegerator taps, seasonal snacks) driven by employee votes rather than coordinator guesswork.
- Keep break room spending within a defined monthly budget per location with clear visibility for office managers.

---

## 3. User Personas

### 3.1 Employee (Standard User)
The majority of users. Can browse current inventory, submit restocking requests for existing items, propose new items, vote on rotating selections, and view the status of their own past requests. Interacts with the system casually -- typically a 30-second interaction to check stock or drop a request. Has no administrative capabilities.

### 3.2 Break Room Coordinator
Responsible for purchasing and maintaining the physical break room inventory at one or more locations. Reviews and actions pending requests, places orders (outside the system), marks items as restocked, manages the approved item catalog, and configures low-stock thresholds. Typically one coordinator per office location. This is the system's primary operational user.

### 3.3 Office Manager
Has oversight of break room spending and policy. Can view budget dashboards, approve or reject high-cost item proposals, close or suspend voting rounds, and configure budget limits. Does not typically handle day-to-day restocking but needs visibility and control over the program.

### 3.4 IT Administrator
Manages user accounts and location configuration. Can provision users, assign roles, and configure location-level settings. Not a day-to-day operational user.

---

## 4. Locations and Break Rooms

### 4.1 Location Structure
The system must support multiple office locations, each with one or more break rooms. Each break room is configured independently with its own inventory, request queue, and settings. A coordinator may be assigned to one or more break rooms.

### 4.2 Break Room Record
Each break room must have:
- Name and ID
- Associated office location
- Assigned coordinator(s)
- Kegerator present: yes/no (enables kegerator features for that room)
- Monthly restock budget (in USD)
- Active/inactive status

---

## 5. Item Catalog

### 5.1 Catalog Structure
The system maintains a master catalog of all items that have ever been approved for any break room. Items in the catalog may be assigned to one or more break rooms as active stock. The catalog is managed by the Break Room Coordinator and Office Manager roles.

Each catalog item must include:
- Item name
- Category (see Section 5.2)
- Brand (optional)
- Description (optional)
- Unit size or pack size (e.g., "12 oz can", "24-pack", "1 lb bag")
- Approximate unit cost
- Preferred vendor or purchase source (optional, free text)
- Photo (optional, one image per item)
- Tags (optional, user-defined, e.g., "vegan", "gluten-free", "caffeine-free")
- Active/inactive status

### 5.2 Item Categories
The system must support the following categories. Admins may add subcategories; top-level categories are fixed:

- Beverages (subcategories: Soda, Sparkling Water, Juice, Energy Drinks, Non-Alcoholic Beer, Other Beverages)
- Beer & Cider (subcategories: Domestic, Craft, IPA, Stout, Lager, Cider, Non-Alcoholic)
- Coffee & Tea (subcategories: Ground Coffee, Whole Bean, K-Cups, Tea Bags, Creamers & Sweeteners)
- Snacks -- Sweet (subcategories: Candy, Chocolate, Cookies, Granola Bars)
- Snacks -- Savory (subcategories: Chips, Crackers, Nuts & Seeds, Pretzels, Popcorn)
- Fresh & Refrigerated (subcategories: Fruit, Yogurt, String Cheese, Deli Items)
- Frozen
- Condiments & Supplies (subcategories: Utensils, Napkins, Paper Plates, Cups)
- Health & Wellness (subcategories: Protein Bars, Electrolyte Drinks, Supplements)

### 5.3 Per-Break-Room Inventory Settings
When an item from the catalog is assigned to a specific break room, the following settings are configured at the break-room level:

- Target stock quantity (desired on-hand level after each restock)
- Low-stock threshold (quantity at which a low-stock alert is triggered)
- Current on-hand quantity (updated by coordinator after each restock)
- Restock frequency preference (as-needed, weekly, biweekly -- informational only)
- Active in this break room: yes/no

---

## 6. Inventory Tracking

### 6.1 On-Hand Quantities
Coordinators must be able to manually update the current on-hand quantity for any item in their break room at any time. Updates are logged with a timestamp and the updating user's identity.

The system does not integrate with any physical counting device in v1. All quantity updates are manual.

### 6.2 Consumption Estimation
The system must provide an estimated days-remaining figure for each item based on the item's historical consumption rate. Consumption rate is calculated from the history of coordinator restock updates: the system infers average daily consumption by dividing units consumed (difference between restocked quantity and current quantity at the time of next update) by the number of days between updates.

This estimate must be clearly labeled as an approximation and must not be displayed for items with fewer than three restock cycles of history.

### 6.3 Low-Stock Alerts
When any item's on-hand quantity falls at or below its configured low-stock threshold, the system must:
- Display a visual indicator on that item in the break room inventory view
- Add the item to the coordinator's low-stock queue
- Send a notification to the assigned coordinator (see Section 10)

Low-stock thresholds are set per item per break room. Coordinators may manually suppress a low-stock alert for a specific item for a configurable snooze period (1 day, 3 days, or until next restock).

### 6.4 Restock Log
Every time a coordinator updates an item's on-hand quantity upward (a restock event), the system must log:
- Item and break room
- Previous quantity
- New quantity (restocked to)
- Estimated cost of the restock (auto-calculated from unit cost x units added, editable by coordinator)
- Coordinator who performed the update
- Timestamp

This log forms the basis for budget tracking and consumption history.

---

## 7. Employee Requests

### 7.1 Restocking Requests
Any authenticated employee may submit a restocking request for any item currently active in their break room. The request form must include:
- Item (selected from active items in the employee's break room)
- Requested quantity (optional, defaults to "standard restock")
- Reason or note (optional, free text, 280 character limit)

Duplicate requests: if another employee has already submitted an open request for the same item in the same break room, the system must not create a second request. Instead, the submitting employee must be shown the existing request and offered the ability to add a +1 (upvote) to that request to signal additional demand.

### 7.2 New Item Proposals
Employees may propose items not currently in the break room catalog. A new item proposal must include:
- Item name (required)
- Category (required)
- Brand (optional)
- Description or link (optional, e.g., a link to the product on Amazon or the vendor site)
- Why they want it (optional, free text)

New item proposals enter a pending state. The coordinator reviews proposals and may: approve the item into the catalog and assign it to the break room, decline the proposal with an optional explanation, or request more information from the proposer.

Employees may upvote any pending proposal. Proposals are sorted in the coordinator's review queue by upvote count descending. When a proposal is approved or declined, the proposer receives an in-app notification and the outcome is visible to all employees who upvoted it.

### 7.3 Request Status Visibility
Employees must be able to view the current status of any open restocking request or proposal in their break room, not just their own. Status values for restocking requests: Open, In Progress (coordinator has acknowledged), Fulfilled, Declined. Status values for new item proposals: Pending Review, Approved, Declined, More Info Requested.

### 7.4 Request History
Employees may view their own full request and proposal history. Coordinators may view the full request history for their break room(s), filterable by date range, status, and item.

---

## 8. Kegerator Management

### 8.1 Eligibility
Kegerator features are only available for break rooms configured with "Kegerator present: yes." Sections 8.2 through 8.6 apply only to those break rooms.

### 8.2 Current Tap Display
The break room's inventory page must prominently display the current keg on tap, including: beer name, style, brewery, ABV, a brief description, and an optional photo. The coordinator updates this record when the keg is changed.

### 8.3 Keg Log
The system must maintain a log of every keg that has been on tap, including the date it went on, the date it was kicked or removed, and an optional coordinator note. This log is viewable by all employees.

### 8.4 Upcoming Tap Voting
The coordinator may open a voting round to select the next keg. A voting round has:
- A title (e.g., "May Tap Selection")
- An open date and close date
- A slate of candidate beers (minimum 2, maximum 8)
- Voting method: Simple Plurality or Ranked Choice (coordinator selects at round creation)

Each candidate in a voting round must include: beer name, brewery, style, ABV, description, and an optional link to the brewery or BeerAdvocate/Untappd page for more information.

Coordinators may add or remove candidates while the round is in the Pending (not yet open) state. Once a round is open, the candidate list is locked.

### 8.5 Voting

#### Simple Plurality
Each employee may cast one vote for one candidate. Votes are anonymous -- the system records only that a vote was cast by an authenticated user, not which specific user voted for which candidate. An employee may change their vote at any time before the round closes. Final results are revealed when the coordinator closes the round or the close date passes.

#### Ranked Choice
Each employee ranks all candidates in order of preference (1 = most preferred). The system must implement standard single transferable vote (STV) elimination logic: the candidate with the fewest first-preference votes is eliminated in each round, and votes for that candidate transfer to the voter's next-ranked remaining candidate, until one candidate has a majority. Partial rankings are not accepted -- employees must rank all candidates to submit a ballot.

The ranked choice tabulation logic must be implemented as a standalone, stateless microservice deployed independently from the main application. Input and output are JSON over HTTP. This architectural decision was made by the engineering lead who evaluated several off-the-shelf ranked-choice libraries and found none that met the team's auditability requirements. All other application logic resides in the main web app with no prescribed architectural separation.

Intermediate round-by-round tabulation results must be stored and displayable after the round closes so employees can audit how the winner was determined.

#### Both Methods
While a voting round is open, employees may see: how many total votes have been cast and the list of candidates. They must not be able to see per-candidate vote counts or rankings until the round is closed, to avoid bandwagon effects. After the round closes, full results are visible to all employees.

### 8.6 Keg Tap Queue
The coordinator may maintain an optional queue of approved upcoming kegs. Items in the queue are visible to employees as a "coming soon" list. The queue is reorderable by the coordinator. When a keg goes on tap, the coordinator may pull the next item from the queue.

---

## 9. Budget Management

### 9.1 Monthly Budget Configuration
Office managers must be able to set a monthly restock budget per break room in USD. Budgets reset on the first day of each calendar month.

### 9.2 Spend Tracking
Every coordinator restock log entry includes an estimated cost (see Section 6.4). The system must aggregate these costs by break room and display:
- Amount spent in the current calendar month
- Amount remaining against the monthly budget
- A spend trend chart for the trailing 12 months

### 9.3 Budget Alerts
The system must notify the coordinator and office manager when spend in the current month reaches 80% of the monthly budget, and again when it reaches 100%.

### 9.4 Budget Visibility
Employees do not have visibility into budget figures. Budget information is visible only to the Coordinator, Office Manager, and IT Admin roles.

### 9.5 New Item Cost Approval Threshold
Office managers may configure a per-item cost threshold above which new item proposals require Office Manager approval before the coordinator may add them to the catalog. For example, if the threshold is set to $50 per unit, any proposed item with an approximate unit cost above $50 would be routed to the Office Manager for approval before the coordinator can act on it.

---

## 10. Notifications

The system must support in-app and email notifications. Users may configure which notification types they receive for each channel (in-app vs. email) within their role's permitted set.

Notification events:

| Event | Notified Roles |
|---|---|
| Item falls below low-stock threshold | Coordinator |
| New restocking request submitted | Coordinator |
| New item proposal submitted | Coordinator |
| Item proposal approved or declined | Proposing employee + upvoters |
| Restocking request fulfilled | Requesting employee + upvoters |
| Kegerator voting round opens | All employees at that location |
| Kegerator voting round closes (results available) | All employees who voted |
| Monthly budget reaches 80% | Coordinator, Office Manager |
| Monthly budget reaches 100% | Coordinator, Office Manager |
| High-cost item proposal requires approval | Office Manager |

All notifications must be delivered within 5 minutes of the triggering event. Employees may opt out of kegerator voting notifications at the individual level without affecting other notification preferences.

---

## 11. Reporting

### 11.1 Standard Reports
The following reports must be available to Coordinator and Office Manager roles, exportable to CSV:

- **Current Inventory Report:** On-hand quantities, low-stock flags, and estimated days remaining for all active items in a selected break room.
- **Restock History Report:** All restock log entries for a break room within a configurable date range, including estimated costs.
- **Request Activity Report:** All restocking requests and new item proposals for a break room within a date range, with status and resolution.
- **Budget Summary Report:** Monthly spend vs. budget by break room for a configurable date range.
- **Kegerator Voting History:** All completed voting rounds with candidate lists, vote counts, and winner for each round.

### 11.2 Office Manager Dashboard
A summary dashboard for Office Managers must display across all locations:
- Current month spend vs. budget per break room
- Number of open restocking requests pending coordinator action
- Number of pending new item proposals
- Active kegerator voting rounds
- Items flagged as low stock across all locations

---

## 12. Technical and Non-Functional Requirements

The system is a Web App. Technology choices are at the discretion of the development team except as noted below.

The front-end application must be implemented as a React single-page application. This requirement comes from the internal platform team, which has standardized on React across all internal tooling and provides a shared component library and design system that this application is expected to use. No other front-end frameworks will be supported by the platform team for internal tools.

The system must support at least 300 concurrent authenticated users without degradation in response time. Standard page loads must complete in under 2 seconds. Vote tabulation results for ranked-choice rounds must be computed and available within 10 seconds of a round closing, regardless of ballot count.

Data must be retained for a minimum of 3 years. User accounts must be provisionable via SSO integration with the company's existing Microsoft Entra ID deployment. Passwords are managed by Entra ID; the application does not store passwords. Sessions must expire after 8 hours of inactivity.

The application must be accessible from mobile browsers without a dedicated native app. A responsive layout that functions on screen widths down to 375px is required.

---

## Appendix A: Voting Round Status Lifecycle

| Status | Description |
|---|---|
| Draft | Round created, candidates being configured, not yet visible to employees |
| Pending | Round finalized and visible to employees but voting has not opened yet |
| Open | Voting is active; employees may cast or change ballots |
| Closed | Voting period has ended; results are visible |
| Archived | Round is moved to historical log after the selected beer has been tapped |

---

## Appendix B: Request Status Lifecycle

**Restocking Request**

| Status | Description |
|---|---|
| Open | Submitted, awaiting coordinator acknowledgment |
| In Progress | Coordinator has acknowledged; order placed or restock pending |
| Fulfilled | Item has been restocked; on-hand quantity updated |
| Declined | Coordinator declined with optional explanation |

**New Item Proposal**

| Status | Description |
|---|---|
| Pending Review | Awaiting coordinator review |
| Pending Approval | Awaiting Office Manager cost-threshold approval |
| Approved | Item added to catalog |
| Declined | Coordinator or Office Manager declined |
| More Info Requested | Coordinator has asked proposer for additional details |

---

*End of Document*

---

## Clarifications (April 29, 2026)

- Frontend approach: React SPA + .NET API (separate frontend, not MVC UI).
- UI requirement: React SPA is a hard requirement; proceed with a React SPA exception to MVC UI.
- Data storage: SQLite for development with a planned switch to Azure SQL for production.
- Auth: JWT tokens for API authentication and authorization; basic auth tables in SQLite for dev.
- Entra ID: Mimic Entra-style login for now, and enable Entra integration via a feature flag when ready.
- Branding: No logo available.
- Additional success metrics: None beyond the PRD.
- Integration testing: Use mocks/stubs with test data and test credentials for email notifications and the ranked-choice microservice; no rate limits now (configurable later as an enhancement).
