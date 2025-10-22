# Google Apps Script Triggers Setup Guide

This document explains which functions should be set up as triggers and how to configure them.

## Table of Contents
- [What are Triggers?](#what-are-triggers)
- [Automated Analysis Triggers](#automated-analysis-triggers)
- [Manual Setup Instructions](#manual-setup-instructions)
- [Trigger Management](#trigger-management)

---

## What are Triggers?

Google Apps Script triggers allow functions to run automatically based on:
- **Time-based**: Run at specific intervals (every 30 minutes, hourly, daily, etc.)
- **Event-based**: Run when specific events occur (on form submit, on spreadsheet open, etc.)

---

## Automated Analysis Triggers

### 1. DDD Analysis Automation (Every 30 Minutes)

**Function:** `setupAutomation()`
**File:** `Automation.gs`
**Purpose:** Runs Data Disruptor Detection analysis every 30 minutes during events

#### How to Enable:
```javascript
// Method 1: Run from Script Editor
1. Open Script Editor
2. Select "Automation.gs"
3. Select function: setupAutomation
4. Click Run ▶️

// Method 2: Run from Spreadsheet Menu
1. In your spreadsheet, go to: Extensions → Apps Script
2. Find and run setupAutomation()
```

#### What It Does:
- Runs `runAutomatedAnalysis()` every 30 minutes
- Analyzes only checked-in guests
- Updates DDD sheet with fraud detection results
- Logs all activity for debugging

#### How to Disable:
```javascript
// Run this function to stop automation:
stopAutomation()
```

#### Check Status:
```javascript
// Run this to see if automation is active:
checkAutomationStatus()
```

---

## Manual Setup Instructions

### Option A: Using the Script Editor (Recommended)

1. **Open Script Editor**
   - In Google Sheets: Extensions → Apps Script

2. **Navigate to Automation.gs**

3. **Run Setup Function**
   - Select `setupAutomation` from dropdown
   - Click Run (▶️) button
   - Authorize the script if prompted

4. **Verify Setup**
   - You should see a popup: "✅ Automation Started!"
   - Trigger will run every 30 minutes

### Option B: Using Triggers Interface

1. **Open Triggers Panel**
   - In Script Editor: Click clock icon ⏰ (left sidebar)
   - Or go to: Edit → Current project's triggers

2. **Add a New Trigger**
   - Click "+ Add Trigger" (bottom right)
   - Configure:
     ```
     Function to run: runAutomatedAnalysis
     Deployment: Head
     Event source: Time-driven
     Type of time based trigger: Minutes timer
     Minute interval: Every 30 minutes
     ```

3. **Save Trigger**
   - Click "Save"
   - Authorize if needed

---

## Trigger Management

### View Active Triggers

```javascript
function listAllTriggers() {
  const triggers = ScriptApp.getProjectTriggers();
  triggers.forEach(trigger => {
    Logger.log('Function: ' + trigger.getHandlerFunction());
    Logger.log('Event Type: ' + trigger.getEventType());
    Logger.log('---');
  });
}
```

### Delete All Triggers

```javascript
function deleteAllTriggers() {
  const triggers = ScriptApp.getProjectTriggers();
  triggers.forEach(trigger => {
    ScriptApp.deleteTrigger(trigger);
  });
  Logger.log('All triggers deleted');
}
```

### Delete Specific Trigger

```javascript
function deleteSpecificTrigger(functionName) {
  const triggers = ScriptApp.getProjectTriggers();
  triggers.forEach(trigger => {
    if (trigger.getHandlerFunction() === functionName) {
      ScriptApp.deleteTrigger(trigger);
    }
  });
  Logger.log('Deleted triggers for: ' + functionName);
}
```

---

## Recommended Trigger Schedule

### During Event (Active Period)

| Function | Interval | Purpose |
|----------|----------|---------|
| `runAutomatedAnalysis` | Every 30 minutes | Monitor guest check-ins and detect fraud patterns |

### After Event (Maintenance)

| Function | Schedule | Purpose |
|----------|----------|---------|
| All triggers | DISABLED | Stop automation after event concludes |

---

## Event Workflow

### Before Event
```
1. Run setupAutomation() - starts 30-minute DDD checks
2. Verify with checkAutomationStatus()
```

### During Event
```
1. Automation runs every 30 minutes automatically
2. Check logs for any issues
3. DDD sheet updates with new violations
```

### After Event
```
1. Run stopAutomation() - disables all triggers
2. Export data with exportAllSheetsAsCsv()
3. Generate final reports
```

---

## Troubleshooting

### Trigger Not Running?

**Check Execution Logs:**
```
1. Script Editor → Executions (left sidebar)
2. Look for "runAutomatedAnalysis" entries
3. Check for errors
```

**Common Issues:**
- Authorization required (re-authorize the script)
- Trigger was deleted (run setupAutomation() again)
- Script quota exceeded (check Apps Script quotas)

### Multiple Triggers Running?

**Fix:**
```javascript
// Run this to clean up duplicates:
stopAutomation()
// Wait 1 minute, then:
setupAutomation()
```

### Check Trigger Execution History

```
1. Open Script Editor
2. Click "Executions" (left sidebar with play icon)
3. Filter by "runAutomatedAnalysis"
4. View status, duration, and errors
```

---

## Apps Script Quotas

**Consumer Account (Free):**
- Triggers total runtime: 90 min/day
- Concurrent executions: 30
- Trigger count: 20

**Workspace Account:**
- Triggers total runtime: 6 hours/day
- Concurrent executions: 30
- Trigger count: 20

**Current Usage:**
- 30-min interval = 48 triggers/day
- Each run ≈ 10-30 seconds
- Total runtime: ~24-48 min/day ✅ Well within limits

---

## Advanced: Custom Triggers

### Create Custom Time-Based Trigger

```javascript
function createCustomTrigger(functionName, intervalMinutes) {
  ScriptApp.newTrigger(functionName)
    .timeBased()
    .everyMinutes(intervalMinutes)
    .create();

  Logger.log('Created trigger for ' + functionName + ' every ' + intervalMinutes + ' minutes');
}
```

### Create Form Submit Trigger

```javascript
function createFormSubmitTrigger() {
  ScriptApp.newTrigger('onFormSubmit')
    .forSpreadsheet(SpreadsheetApp.getActive())
    .onFormSubmit()
    .create();

  Logger.log('Form submit trigger created');
}
```

### Create Spreadsheet Edit Trigger

```javascript
function createEditTrigger() {
  ScriptApp.newTrigger('onEdit')
    .forSpreadsheet(SpreadsheetApp.getActive())
    .onEdit()
    .create();

  Logger.log('Edit trigger created');
}
```

---

## Notes

- **setupAutomation()** automatically removes old triggers before creating new ones (prevents duplicates)
- Triggers persist even if you close the spreadsheet
- Triggers run in the background (you don't need to have the sheet open)
- All trigger executions are logged in Apps Script Executions panel
- Triggers run with the permissions of the user who created them

---

## Quick Reference

| Command | What It Does |
|---------|--------------|
| `setupAutomation()` | Start 30-minute DDD automation |
| `stopAutomation()` | Stop all automation triggers |
| `checkAutomationStatus()` | Check if automation is running |
| `runAutomatedAnalysis()` | Manually run the analysis once |

---

**Last Updated:** October 2025
**Maintained By:** Wall 2025 Event Team
