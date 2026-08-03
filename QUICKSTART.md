# 🚀 QUICK START - Customer Churn Prediction System

## ⚠️ IMPORTANT: PowerShell Issue Detected

Your system has PowerShell script execution disabled. **Use Command Prompt (cmd.exe) instead.**

---

## 🎯 Fastest Way to Get Running (5 Steps)

### Step 1: Open Command Prompt

1. Press `Win + R`
2. Type `cmd`
3. Press Enter

### Step 2: Navigate to Project

```cmd
cd "c:\Users\aryal\OneDrive\Documents\customer churn"
```

### Step 3: Run Automated Setup

```cmd
setup.bat
```

**This will:**
- ✅ Train the ML model (5-10 minutes)
- ✅ Install all dependencies
- ✅ Set up backend and frontend

**Wait for it to complete!** You'll see "Setup Complete!" when done.

### Step 4: Start All Services

```cmd
start.bat
```

This opens two new windows:
- Backend Server (http://localhost:8000)
- Frontend Server (http://localhost:5173)

### Step 5: Open Your Browser

Go to: **http://localhost:5173**

🎉 **Done!** You should see the Customer Churn Prediction system!

---

## 🔧 If Automated Setup Fails

Run these commands **one by one** in Command Prompt:

### Train ML Model
```cmd
cd ml
pip install tensorflow scikit-learn pandas numpy matplotlib seaborn joblib
python train.py
cd ..
```

### Setup Backend
```cmd
cd backend
pip install fastapi uvicorn pymongo pydantic pydantic-settings tensorflow scikit-learn pandas numpy joblib python-multipart

mkdir app\models
xcopy /E /I /Y ..\ml\saved_model app\models\saved_model
copy ..\ml\preprocessor.joblib app\models\
copy ..\ml\metrics.json app\models\

cd ..
```

### Setup Frontend
```cmd
cd frontend
npm install
echo VITE_API_URL=http://localhost:8000 > .env
cd ..
```

### Start Backend (New Terminal)
```cmd
cd backend
python -m uvicorn app.main:app --reload
```

### Start Frontend (Another New Terminal)
```cmd
cd frontend
npm run dev
```

---

## 📋 Prerequisites Check

Before running setup, ensure you have:

- ✅ **Python 3.10+** → `python --version`
- ✅ **Node.js 18+** → `node --version`
- ✅ **pip** → `pip --version`
- ✅ **npm** → `npm --version`

If any are missing, install them first!

---

## 🎯 What You'll See

### After Training (Step 3)
Files created in `ml/`:
- `saved_model/` folder
- `preprocessor.joblib`
- `metrics.json`
- `confusion_matrix.png`
- `roc_curve.png`
- `training_history.png`

### After Starting (Step 4)
Two command windows will open:
1. **Backend** - Shows FastAPI server logs
2. **Frontend** - Shows Vite dev server

### In Your Browser (Step 5)
- Home page with features
- Predict page with customer form
- Dashboard with analytics

---

## 🆘 Troubleshooting

### "Python not found"
Install from: https://www.python.org/downloads/
✅ Check "Add Python to PATH"

### "Node.js not found"
Install from: https://nodejs.org/
Use LTS version

### "Port already in use"
Close other applications using ports 8000 or 5173

### Training takes forever
Normal! With sample data: 1-2 minutes
With full dataset: 5-10 minutes

### Frontend shows errors
Make sure backend is running first!

---

## 📞 Need Help?

1. Check `SETUP_GUIDE.md` for detailed instructions
2. Check `README.md` for full documentation
3. Check terminal output for error messages

---

## ✅ Success Checklist

After setup, verify:

- [ ] ML model files exist in `ml/saved_model/`
- [ ] Backend starts without errors
- [ ] Frontend starts without errors
- [ ] Can access http://localhost:8000/docs
- [ ] Can access http://localhost:5173
- [ ] Can make a prediction on the Predict page

---

**Ready? Open Command Prompt and run `setup.bat`!** 🚀
