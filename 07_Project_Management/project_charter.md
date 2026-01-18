# Project Charter: Data Center Migration

**Project Name:** Enterprise Server Upgrade 2024
**Project Manager:** Pradip Pandey
**Budget:** $50,000
**Timeline:** 3 Months

## Scope
Migrate legacy on-premise Exchange servers to Office 365 and upgrade physical virtualization hosts to Dell PowerEdge R740.

## Stakeholders
*   **CTO:** John Smith (Sponsor)
*   **IT Ops Team:** Execution
*   **Finance Dept:** User Testing Group

## WBS (Work Breakdown Structure)
1.  **Phase 1: Planning**
    *   Vendor Selection
    *   Procurement
2.  **Phase 2: Execution**
    *   Rack & Stack Hardware
    *   Install ESXi
    *   Configure vCenter
3.  **Phase 3: Migration**
    *   Mailbox Sync
    *   Cutover Weekend

## Risk Matrix
| Risk | Probability | Impact | Mitigation |
| :--- | :--- | :--- | :--- |
| Hardware Delay | Medium | HIgh | Order 4 weeks early |
| Data Corruption | Low | Critical | Full Backups + Snapshots |
