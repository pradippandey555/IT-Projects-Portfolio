# IT Help Desk Knowledge Base

## KB001: Printer Troubleshooting
**Issue:** User cannot print to "Main-Office-HP".
**Steps:**
1.  Open **Services.msc**.
2.  Locate **Print Spooler**.
3.  Right-click -> **Restart**.
4.  Clear print queue if stuck: `C:\Windows\System32\spool\PRINTERS`.

## KB002: Outlook Not Connecting
**Issue:** "Disconnected" status in status bar.
**Steps:**
1.  Check Internet Connectivity.
2.  Press `Ctrl + Right-Click` on Outlook icon in taskbar -> **Connection Status**.
3.  If failing, create new Outlook Profile:
    *   Control Panel -> Mail -> Show Profiles -> Add.

## KB003: BSOD Analysis
**Issue:** System crashes with Blue Screen.
**Steps:**
1.  Download **BlueScreenView**.
2.  Open `.dmp` file from `C:\Windows\Minidump`.
3.  Identify driver causing crash (e.g., `nvlddmkm.sys` = Nvidia).
4.  Update driver or rollback.
