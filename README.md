# Wall 2025 V.3 - Event Management System

A comprehensive Google Apps Script-based event management system with guest registration, real-time analytics, fraud detection, and interactive visualizations.

## 🎯 Overview

This is a **Google Apps Script** project that provides:
- ✅ Guest check-in and verification system
- 📊 Real-time demographic analytics
- 🔍 Fraud detection (Data Disruptor Detection)
- 📈 Statistical analysis and correlations
- 🎨 Interactive visualization displays
- 📸 Photo upload and management
- 🗺️ Geographic distribution mapping
- 🤝 Guest compatibility matching

---

## 📁 Project Structure

### Backend (Google Apps Script .gs files)

| File | Purpose | Key Functions |
|------|---------|---------------|
| **Config.gs** | Centralized configuration | Sheet names, column indices, constants |
| **MenuBuilder.gs** | Custom spreadsheet menus | onOpen() - creates all menus |
| **Router.gs** | Web app routing | doGet() - serves all pages |
| **Code.gs** | Main backend logic | Check-in, photo upload, data retrieval |
| **DataClean.gs** | Data processing | Cleans and filters form responses |
| **DDD.gs** | Fraud detection | Detects suspicious/fake responses |
| **Automation.gs** | Trigger management | Auto-runs DDD every 30 minutes |
| **Pan_Analytics.gs** | Analytics engine | Builds master analytics sheets |
| **Pan_Validation.gs** | Setup validation | Validates analytics configuration |
| **V_Cramer.gs** | Statistical analysis | Cramér's V correlation calculations |
| **Guest_Similarity.gs** | Matchmaking | Guest compatibility matching |
| **Analytics_Report_Master.gs** | Label generation | Creates guest labels and reports |
| **SheetDesc.gs** | Documentation | Auto-generates data dictionary |
| **Export_CSV.gs** | Data export | Exports all sheets as CSV files |
| **Utilities.gs** | Helper functions | Testing and utility functions |

### Frontend (HTML files)

| File | Purpose | Features |
|------|---------|----------|
| **Display.html** | Display orchestrator | Manages stage rotation and transitions |
| **CheckInInterface.html** | Guest check-in UI | Verification, screen name, photo upload |
| **intro.html** | Welcome screen | Terminal-style intro with animations |
| **wall.html** | Network visualization | Demographics with CRT scanline effects |
| **mm.html** | Matchmaker display | Guest compatibility cards |
| **map.html** | Geographic map | Leaflet.js ZIP code visualization |
| **MapDisplay.html** | Alt map display | Map with scrolling content |

---

## 🚀 Quick Start

### 1. Initial Setup

```javascript
// Run this ONCE when setting up:
1. Open Google Sheets with your Form Responses
2. Go to: Extensions → Apps Script
3. Copy all .gs files into the Script Editor
4. Copy all .html files as HTML files
5. Save the project
```

### 2. Deploy Web App

```javascript
1. In Script Editor: Deploy → New deployment
2. Type: Web app
3. Description: "Wall 2025 Event System"
4. Execute as: Me
5. Who has access: Anyone
6. Click "Deploy"
7. Copy the Web App URL
```

### 3. Configure Your Spreadsheet

**Required Sheets:**
- `Form Responses 1` - Raw form submissions
- `Form Responses (Clean)` - Processed data (auto-created)
- `DDD (Checked-In Only)` - Fraud detection (auto-created)
- Other sheets auto-created by analytics

### 4. Set Up Automation (Optional)

```javascript
// Enable 30-minute fraud detection:
setupAutomation()

// Check if it's running:
checkAutomationStatus()

// Turn it off after event:
stopAutomation()
```

See [TRIGGERS.md](TRIGGERS.md) for detailed trigger documentation.

---

## 📊 Data Flow

```
Guest submits form
        ↓
Form Responses 1 (Raw)
        ↓
DataClean.gs processes → Form Responses (Clean)
        ↓
        ├─→ DDD.gs → DDD Sheet (fraud detection)
        ├─→ Pan_Analytics.gs → Pan_Master, Pan_Dict
        ├─→ V_Cramer.gs → V_Cramers (correlations)
        └─→ Analytics_Report_Master.gs → Label_Report
        ↓
Display pages show live data
```

---

## 🌐 Web App Pages

Access via: `YOUR_WEB_APP_URL?page=PAGENAME`

| URL Parameter | Page | Description |
|---------------|------|-------------|
| `?page=display` | Display System | Main rotation orchestrator |
| `?page=checkin` | Check-In | Guest verification portal |
| `?page=intro` | Welcome | Terminal-style intro |
| `?page=wall` | Network Wall | Demographic visualizations |
| `?page=mm` | Matchmaker | Compatibility display |
| `?page=map` | Geographic Map | ZIP code distribution |

**Example:**
```
https://script.google.com/macros/s/ABC123/exec?page=checkin
```

---

## 🎨 Features

### Guest Check-In System

**File:** CheckInInterface.html + Code.gs

**Features:**
- ZIP code verification
- Gender verification
- Date of birth verification
- Screen name updates
- Photo upload with preview
- Real-time validation

**Functions:**
- `checkInGuest({zip, gender, dob})` - Verify and check in guest
- `updateGuestScreenName({uid, newScreenName})` - Update screen name
- `uploadGuestPhoto({uid, fileName, mimeType, base64Data})` - Upload photo

### Fraud Detection (DDD)

**File:** DDD.gs

**Detects:**
- Birthday format issues
- Song request problems
- Host relationship inconsistencies
- Education/career mismatches
- Generic/suspicious responses
- Meme answers
- Unknown guests

**Functions:**
- `detectDataDisruptors()` - Run DDD on all responses
- `detectDataDisruptorsCheckedIn()` - Run DDD on checked-in only
- `runDDDAll()` - Menu wrapper for all
- `runDDDCheckedIn()` - Menu wrapper for checked-in

### Analytics Engine

**File:** Pan_Analytics.gs

**Creates:**
- Pan_Master - Master analytics sheet with coded variables
- Pan_Dict - Data dictionary
- Distributions (Clean) - Response distributions

**Functions:**
- `buildPanSheets()` - Build all Pan sheets
- `buildDistributions()` - Build distribution analysis
- `runAllAnalytics()` - Run complete analytics pipeline

### Statistical Analysis

**File:** V_Cramer.gs

**Calculates:**
- Cramér's V correlation coefficients
- Chi-square statistics
- Cross-tabulations between all demographic variables

**Functions:**
- `buildCramersVClean()` - Calculate all correlations
- `calculateCramersV(var1, var2)` - Calculate single correlation

### Guest Matching

**File:** Guest_Similarity.gs

**Features:**
- Compatibility scoring based on interests
- Music preference matching
- Zodiac compatibility
- Photo integration

**Functions:**
- `getCompatibilityMatches()` - Get top matches for all guests
- Used by mm.html for matchmaker display

---

## 📋 Menu Functions

### 🔧 Admin Tools

| Menu Item | Function | What It Does |
|-----------|----------|--------------|
| Export All Sheets as CSV | `exportAllSheetsAsCsv()` | Exports all sheets to Google Drive |

### 📋 Documentation

| Menu Item | Function | What It Does |
|-----------|----------|--------------|
| Generate Master_Desc | `generateMasterDesc()` | Creates data dictionary |
| Refresh All Analytics | `refreshAllAnalytics()` | Rebuilds all analytics |

### 📊 Analytics

| Menu Item | Function | What It Does |
|-----------|----------|--------------|
| Run All Analytics | `runAllAnalytics()` | Complete analytics pipeline |
| Build Pan Sheets | `buildPanSheets()` | Create Pan_Master and Pan_Dict |
| Build Distributions | `buildDistributions()` | Create distribution analysis |
| Build Cramér's V | `buildCramersVClean()` | Statistical correlations |
| Generate Master Label Report | `generateMasterLabelReport()` | Create guest labels |
| Run DDD (All) | `runDDDAll()` | Fraud detection - all guests |
| Run DDD (Checked-In Only) | `runDDDCheckedIn()` | Fraud detection - checked-in |
| Check Setup | `checkSetup()` | Validate configuration |

---

## ⚙️ Configuration

### Sheet Names (Config.gs)

```javascript
SHEET_NAME = 'Form Responses (Clean)'
FORM_RESPONSES_ORIGINAL = 'Form Responses 1'
DDD_SHEET_NAME = 'DDD (Checked-In Only)'
PAN_MASTER_SHEET = 'Pan_Master'
PAN_DICT_SHEET = 'Pan_Dict'
REPORT_SHEET = 'Label_Report'
```

### Column Mapping

All column indices defined in Config.gs:
- Form Responses (Clean): 26 columns
- DDD Sheet: 23 columns

### Timing Constants

```javascript
CYCLE_INTERVAL = 20000 // Display rotation (20 seconds)
LINE_DRAW_TIME = 800    // Animation speed
CRITICAL_ANIMATION_SPEED = 3000 // Alert animations
```

### Color Palette

20 distinct colors for visualizations (defined in Config.gs)

---

## 🔐 Security & Privacy

### Data Protection
- Guest photos stored in Google Drive folder
- Access controlled via Google authentication
- Web app can be restricted to domain users

### Fraud Detection
- DDD system flags suspicious entries
- Composite score calculation
- Fraud probability estimation
- Manual review recommended for high scores

---

## 🛠️ Development

### Google Apps Script Syntax Rules

⚠️ **CRITICAL CONSTRAINTS:**
- ✅ Keep .gs files as JavaScript/Google Apps Script only
- ✅ Keep .html files as HTML only
- ✅ DO NOT mix HTML into .gs files or JavaScript into HTML structure
- ✅ DO NOT convert to Python, Node.js, or any other language
- ✅ Preserve all google.script.run calls and Google Apps Script APIs

### Adding New Features

1. **Backend Functions:** Add to appropriate .gs file
2. **Frontend Pages:** Create new .html file
3. **Routing:** Update Router.gs with new page handler
4. **Configuration:** Add constants to Config.gs
5. **Menus:** Update MenuBuilder.gs if needed

### Testing Functions

```javascript
// Test display page
testOpenDisplay()

// Test all pages
testAllPages()

// Check automation status
checkAutomationStatus()

// Mock check-ins for testing
mockCheckInSpecificGuests()
```

---

## 📈 Analytics Workflow

### Complete Analysis Pipeline

```javascript
// Run this sequence for full analysis:

1. runAllAnalytics()        // Master orchestrator
   ├─ buildPanSheets()      // Creates Pan_Master, Pan_Dict
   ├─ buildDistributions()  // Distribution analysis
   ├─ buildCramersVClean()  // Statistical correlations
   └─ generateMasterLabelReport() // Guest labels

2. detectDataDisruptorsCheckedIn() // Fraud detection

3. exportAllSheetsAsCsv()  // Export results
```

### Manual Steps

```javascript
// Step 1: Clean data
DataClean.gs processes form responses

// Step 2: Build analytics
Analytics → Build Pan Sheets

// Step 3: Run DDD
Analytics → Run DDD (Checked-In Only)

// Step 4: Generate reports
Analytics → Generate Master Label Report

// Step 5: Export
Admin Tools → Export All Sheets as CSV
```

---

## 🚨 Troubleshooting

### Common Issues

**Issue:** "Sheet not found" error
**Fix:** Run the analytics pipeline to create missing sheets

**Issue:** Photos not uploading
**Fix:** Check Drive folder permissions, verify PHOTOS_FOLDER_NAME

**Issue:** Menu items missing
**Fix:** Ensure MenuBuilder.gs exists and onOpen() is not duplicated

**Issue:** Triggers not running
**Fix:** See [TRIGGERS.md](TRIGGERS.md) for trigger troubleshooting

**Issue:** Authorization required
**Fix:** Re-authorize the script in Script Editor

### Debug Mode

```javascript
// Enable detailed logging
Logger.log('Debug info here')

// Check execution logs
Script Editor → Executions (left sidebar)

// View sheet logs
View → Logs (Ctrl+Enter in Script Editor)
```

---

## 📦 Deployment Checklist

### Pre-Event
- [ ] Copy all .gs files to Script Editor
- [ ] Copy all .html files as HTML files
- [ ] Deploy as web app
- [ ] Test all pages load correctly
- [ ] Configure Drive photo folder
- [ ] Run setupAutomation()
- [ ] Verify triggers are active

### During Event
- [ ] Monitor DDD sheet for violations
- [ ] Check trigger execution logs
- [ ] Monitor guest check-ins
- [ ] Display pages running smoothly

### Post-Event
- [ ] Run stopAutomation()
- [ ] Generate final reports
- [ ] Export all sheets as CSV
- [ ] Archive photos from Drive folder
- [ ] Download Analytics results

---

## 🔄 Updates & Maintenance

### Version History
- **V.3** - Current version (consolidated codebase)
- Consolidated from previous iterations
- MapCode.gs removed (duplicate)
- MenuBuilder.gs unified menu system
- Config.gs centralized configuration

### Future Enhancements
- [ ] Real-time websocket updates
- [ ] Mobile app integration
- [ ] Advanced analytics dashboards
- [ ] Machine learning fraud detection
- [ ] Multi-event support

---

## 📞 Support

### Documentation
- [TRIGGERS.md](TRIGGERS.md) - Detailed trigger setup guide
- Code comments in each .gs file
- JSDoc documentation in functions

### Resources
- Google Apps Script Documentation: https://developers.google.com/apps-script
- Google Sheets API: https://developers.google.com/sheets/api
- Leaflet.js (for maps): https://leafletjs.com/

---

## 👥 Credits

**Developed By:** Wall 2025 Event Team
**Technology:** Google Apps Script, HTML5, JavaScript, Leaflet.js
**Last Updated:** October 2025

---

## 📄 License

This project is proprietary event management software.
All rights reserved.

---

## 🤖 AI-Assisted Development

Parts of this codebase were consolidated and optimized with assistance from Claude Code.

**Consolidation Highlights:**
- Eliminated duplicate code (MapCode.gs)
- Fixed critical syntax errors (wall.html)
- Unified menu system (MenuBuilder.gs)
- Centralized configuration (Config.gs)
- Improved code maintainability

---

**Questions?** Check the inline code comments or review [TRIGGERS.md](TRIGGERS.md) for automation setup.
