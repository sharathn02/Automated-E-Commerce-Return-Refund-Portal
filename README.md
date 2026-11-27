# Automated E-Commerce Return & Refund Portal

**Client:** UrbanThread (Simulated D2C Apparel & Footwear Brand)  
**Role:** IT Business Analyst  
**Tools:** Draw.io, Jira, Figma, Excel, SQL  
**Scope:** Requirements Gathering, BPMN, Agile Backlog, Wireframing & UAT

## 1. Project Overview

UrbanThread processes approximately 15,000 monthly orders, but its manual return and refund process creates operational inefficiencies. Customers wait 8–10 business days for refunds, while 35% of customer support tickets relate to returns and refund status inquiries.

To address these challenges, I designed the business requirements and workflows for a **Self-Service Return & Refund Portal** integrated with courier and payment gateway APIs.

## 2. Business Challenges

- **Customer Support:** Manually verifies return eligibility and coordinates pickups through emails.
- **Warehouse:** Receives return packages without RMA IDs, delaying quality inspections.
- **Finance:** Processes refunds through Excel spreadsheets, resulting in a 6% error rate.

## 3. Business Objectives & KPIs

| Metric | Current | Target |
|---|---|---|
| Refund Turnaround | 8–10 business days | Under 48 hours post-QC |
| Return Automation | 0% | 80% |
| Return Support Tickets | 35% | Below 15% |
| Refund Error Rate | 6% | Below 0.5% |

## 4. Proposed Solution

Designed an automated, rules-driven MVP featuring:

- **Self-Service Portal:** Order lookup, return requests, reason selection, and pickup scheduling.
- **Eligibility Engine:** Automated 14-day return validation and business rule enforcement.
- **API Integration:** Automatic RMA generation, courier scheduling, and refund initiation after warehouse QC approval.
- **Exception Queue:** Routes damaged-item claims, expired returns, and high-value orders for manual review.

## 5. Key Portfolio Deliverables

- Stakeholder Matrix & Project Scope
- As-Is and To-Be BPMN Diagrams
- 3 Epics and 9 Agile User Stories
- Given/When/Then Acceptance Criteria
- Low-Fidelity Figma Wireframes
- UAT Test Cases & Requirements Traceability Matrix (RTM)

## 6. Key Risks & Mitigation

- **Return Fraud:** Mandatory photo evidence and warehouse QC verification.
- **API Downtime:** Automated retry queues and IT Operations alerts.
- **Duplicate Refunds:** Transaction validation and duplicate prevention.

**Disclaimer:** UrbanThread is a simulated business. All metrics and outcomes are hypothetical portfolio assumptions.

**Key Skills:** Business Analysis | BPMN | Agile | Jira | Requirements Engineering | UAT | API Workflows
