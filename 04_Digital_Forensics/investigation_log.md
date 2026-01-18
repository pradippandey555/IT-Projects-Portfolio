# Digital Forensics Chain of Custody & Log

**Case ID:** CF-2024-001
**Investigator:** Pradip Pandey
**Date:** 2024-05-20

## Evidence Item 001
*   **Description:** Western Digital 500GB HDD (S/N: WX234...)
*   **Acquisition Method:** FTK Imager
*   **Hash (MD5):** 5d41402abc4b2a76b9719d911017c592
*   **Hash (SHA1):** aaf4c61ddcc5e8a2dabede0f3b482cd9aea9434d

## Analysis Steps (Autopsy 4.19)
1.  **Ingest Modules Run:**
    *   [x] Recent Activity
    *   [x] Hash Lookup
    *   [x] File Type Identification
    *   [x] Exif Parser

2.  **Findings:**
    *   Recovered deleted PDF in `Users/John/Documents` (Shift+Delete).
    *   Browser history indicates access to `malware-site.com` on 2024-05-18.
    *   Registry key `HKCU\Software\Microsoft\Windows\CurrentVersion\Run` contains suspicious entry `updater.exe`.

## Conclusion
The drive contains evidence of malware persistence mechanims.
