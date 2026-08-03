# Customer Churn Prediction - Quick Setup Guide

## 🚀 Quick Start (Windows)

### Option 1: Automated Setup (Recommended)

1. **Open Command Prompt** (not PowerShell)
   - Press `Win + R`
   - Type `cmd` and press Enter

2. **Navigate to project folder:**
   ```cmd
   cd "c:\Users\aryal\OneDrive\Documents\customer churn"
   ```

3. **Run the setup script:**
   ```cmd
   setup.bat
   ```

   This will:
   - ✅ Check Python and Node.js installation
   - ✅ Train the ML model (~5-10 minutes)
   - ✅ Install backend dependencies
   - ✅ Install frontend dependencies
   - ✅ Copy model artifacts

4. **Start all services:**
   ```cmd
   start.bat
   ```

5. **Open your browser:**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:8000/docs

---

### Option 2: Manual Setup

If the automated script doesn't work, follow these steps:

#### Step 1: Train ML Model

```cmd
cd ml
pip install -r requirements.txt
python train.py
cd ..
```

**Expected Output:**
- `saved_model/` folder
- `preprocessor.joblib` file
- `metrics.json` file
- PNG visualization files

#### Step 2: Setup Backend

```cmd
cd backend

REM Install dependencies
pip install -r requirements.txt

REM Create models directory
mkdir app\models

REM Copy model files
xcopy /E /I /Y ..\ml\saved_model app\models\saved_model
copy ..\ml\preprocessor.joblib app\models\
copy ..\ml\metrics.json app\models\

REM Create environment file
copy ..\.env.example .env

cd ..
```

#### Step 3: Setup Frontend

```cmd
cd frontend
npm install
echo VITE_API_URL=http://localhost:8000 > .env
cd ..
```

#### Step 4: Start Services

**Terminal 1 - Backend:**
```cmd
cd backend
uvicorn app.main:app --reload
```

**Terminal 2 - Frontend:**
```cmd
cd frontend
npm run dev
```

**Terminal 3 - MongoDB (Optional):**
```cmd
mongod --dbpath C:\data\db
```

---

## ⚠️ Troubleshooting

### PowerShell Script Execution Error

If you get "running scripts is disabled" error:

**Solution 1:** Use Command Prompt (cmd.exe) instead of PowerShell

**Solution 2:** Enable scripts in PowerShell (as Administrator):
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Python Not Found

Install Python 3.10+ from https://www.python.org/
- ✅ Check "Add Python to PATH" during installation

### Node.js Not Found

Install Node.js 18+ from https://nodejs.org/
- Use the LTS version

### MongoDB Not Found

**Option 1:** Install MongoDB Community Edition
- Download from https://www.mongodb.com/try/download/community

**Option 2:** Use MongoDB Atlas (Cloud)
- Sign up at https://www.mongodb.com/cloud/atlas
- Update `.env` with your connection string

**Option 3:** Skip MongoDB
- The app will work but predictions won't be saved to database

### Port Already in Use

If port 8000 or 5173 is already in use:

**Backend (port 8000):**
```cmd
uvicorn app.main:app --reload --port 8001
```

**Frontend (port 5173):**
Edit `frontend/vite.config.js` and change the port

### Model Training Takes Too Long

The sample dataset is small (25 records) for demonstration. Training should take 1-2 minutes.

For the full dataset (7,000+ records):
- Download from Kaggle: https://www.kaggle.com/datasets/blastchar/telco-customer-churn
- Replace `ml/sample_data.csv`
- Re-run `python train.py`

---

## 📦 What Gets Installed

### Python Packages (Backend + ML)
- tensorflow (ML framework)
- fastapi (backend framework)
- uvicorn (ASGI server)
- pymongo (database)
- pandas, numpy (data processing)
- scikit-learn (preprocessing)
- matplotlib, seaborn (visualization)

### Node.js Packages (Frontend)
- react (UI framework)
- vite (build tool)
- tailwindcss (styling)
- recharts (charts)
- axios (HTTP client)
- react-router-dom (routing)

---

## 🎯 Verification Steps

After setup, verify each component:

### 1. ML Model
```cmd
cd ml
dir saved_model
dir preprocessor.joblib
dir metrics.json
```
All files should exist.

### 2. Backend
Visit http://localhost:8000/docs
You should see the Swagger API documentation.

### 3. Frontend
Visit http://localhost:5173
You should see the home page.

### 4. End-to-End Test
1. Go to http://localhost:5173/predict
2. Click "Load Sample Data"
3. Click "Predict Churn Risk"
4. You should see prediction results

---

## 📊 System Requirements

### Minimum
- **OS:** Windows 10+
- **RAM:** 8 GB
- **Storage:** 10 GB free
- **Python:** 3.10+
- **Node.js:** 18+

### Recommended
- **RAM:** 16 GB
- **Storage:** 20 GB SSD
- **GPU:** Not required (CPU is fine)

---

## 🆘 Getting Help

If you encounter issues:

1. **Check the logs:**
   - Backend: Look at the terminal running uvicorn
   - Frontend: Look at the terminal running npm
   - Browser: Open DevTools (F12) and check Console

2. **Common fixes:**
   - Restart the services
   - Clear browser cache
   - Delete `node_modules` and run `npm install` again
   - Delete `__pycache__` folders

3. **Still stuck?**
   - Check `README.md` for detailed documentation
   - Review `report/Project_Report.md` for technical details

---

## 🎉 Success!

Once everything is running, you should be able to:

✅ Make churn predictions via the web UI
✅ View analytics dashboard
✅ Access API documentation
✅ See prediction results with recommendations

**Enjoy your Customer Churn Prediction System!** 🚀
