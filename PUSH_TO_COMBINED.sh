#!/bin/bash
# Push consolidated code to Wall-2025-V.3-Combined repository

echo "================================================"
echo "  Wall 2025 V.3 - Push to Combined Repository"
echo "================================================"
echo ""

# Check if we're in the right directory
if [ ! -f "README.md" ] || [ ! -f "TRIGGERS.md" ]; then
    echo "❌ Error: Not in Wall-2025-V.3 directory"
    exit 1
fi

echo "✅ Current directory verified"
echo ""

# Show current status
echo "📊 Current Status:"
git log --oneline -3
echo ""

# Ask for confirmation
read -p "Push to Wall-2025-V.3-Combined? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Cancelled"
    exit 0
fi

# Try to push
echo ""
echo "🚀 Pushing to Wall-2025-V.3-Combined..."
echo ""

git push https://github.com/Jf127yfs/Wall-2025-V.3-Combined.git main

if [ $? -eq 0 ]; then
    echo ""
    echo "================================================"
    echo "  ✅ SUCCESS! Code pushed to Combined repo"
    echo "================================================"
    echo ""
    echo "Next steps:"
    echo "1. Visit: https://github.com/Jf127yfs/Wall-2025-V.3-Combined"
    echo "2. Verify all files present"
    echo "3. Review README.md"
    echo "4. Deploy to Google Apps Script"
    echo ""
else
    echo ""
    echo "================================================"
    echo "  ⚠️  Push failed - manual intervention needed"
    echo "================================================"
    echo ""
    echo "Try manually:"
    echo "git remote add combined https://github.com/Jf127yfs/Wall-2025-V.3-Combined.git"
    echo "git push -u combined main"
    echo ""
    echo "Or create repository first at:"
    echo "https://github.com/new"
    echo ""
fi
