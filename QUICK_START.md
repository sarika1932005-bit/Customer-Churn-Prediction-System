# 🚀 Quick Start Guide

## Your System is Ready!

Both servers are running and ready to use.

### Access Your Application

**Frontend:** http://localhost:5173  
**Backend API:** http://localhost:8000  
**API Docs:** http://localhost:8000/docs

---

## Test the Analyze Button (3 Steps)

1. **Open:** http://localhost:5173/predict
2. **Click:** "Load Sample Data" button
3. **Click:** "Predict Churn Risk" button

You should see prediction results in 1-2 seconds!

---

## Manage Your Servers

### Start Everything
```bash
run.bat
```

### Stop Everything
```bash
stop.bat
```

### Manual Start

**Backend:**
```bash
cd backend
python -m uvicorn app.main:app --reload
```

**Frontend:**
```bash
cd frontend
npm run dev
```

---

## Troubleshooting

If the analyze button doesn't work:

1. **Refresh the page** (Ctrl + F5)
2. **Check browser console** (F12) for errors
3. **Verify backend** at http://localhost:8000/docs
4. **Restart servers** using `stop.bat` then `run.bat`

---

**Everything is configured and working! Try it now!** ✅
