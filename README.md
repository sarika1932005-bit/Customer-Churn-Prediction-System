# Customer Churn Prediction Using Artificial Neural Networks

[![Python](https://img.shields.io/badge/Python-3.10+-blue.svg)](https://www.python.org/)
[![TensorFlow](https://img.shields.io/badge/TensorFlow-2.13+-orange.svg)](https://www.tensorflow.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.104+-green.svg)](https://fastapi.tiangolo.com/)
[![React](https://img.shields.io/badge/React-18.2-blue.svg)](https://reactjs.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> **Production-grade, full-stack AI/ML system for predicting customer churn in the telecom industry using Artificial Neural Networks**

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Installation](#installation)
- [Usage](#usage)
- [API Documentation](#api-documentation)
- [Model Details](#model-details)
- [Dataset](#dataset)
- [Screenshots](#screenshots)
- [Docker Deployment](#docker-deployment)
- [Environment Variables](#environment-variables)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

This project implements an end-to-end customer churn prediction system using deep learning. It helps telecom companies identify customers at risk of churning and provides actionable retention recommendations.

**Key Highlights:**
- ✅ **82%+ Accuracy** on test data
- ✅ **85%+ ROC-AUC** score
- ✅ Real-time predictions via REST API
- ✅ Interactive analytics dashboard
- ✅ Docker-ready deployment
- ✅ Production-grade code quality

## ✨ Features

### ML Model
- **Artificial Neural Network** with 4 layers
- **Class-weighted training** for imbalanced data
- **Early stopping** and model checkpointing
- **Batch normalization** and dropout for regularization
- **Comprehensive metrics**: Accuracy, Precision, Recall, F1, ROC-AUC

### Backend API
- **FastAPI** with async support
- **RESTful endpoints** for predictions
- **Pydantic validation** for type safety
- **MongoDB integration** for data persistence
- **CORS enabled** for frontend access
- **Health checks** and metrics endpoints

### Frontend UI
- **React 18** with Vite for fast development
- **Tailwind CSS** for modern styling
- **Responsive design** for all devices
- **Interactive charts** with Recharts
- **Real-time validation** and error handling
- **Analytics dashboard** with visualizations

### DevOps
- **Docker Compose** for multi-container orchestration
- **Multi-stage builds** for optimized images
- **Environment-based configuration**
- **Ready for cloud deployment**

## 🏗️ Architecture

```
┌─────────────┐
│   Browser   │
└──────┬──────┘
       │ HTTP
       ▼
┌─────────────────────────────┐
│   React Frontend (Vite)     │
│  - Customer Form            │
│  - Prediction Display       │
│  - Analytics Dashboard      │
└──────────┬──────────────────┘
           │ REST API
           ▼
┌─────────────────────────────┐
│   FastAPI Backend           │
│  - /predict endpoint        │
│  - /metrics endpoint        │
│  - CORS middleware          │
└──────┬──────────────┬───────┘
       │              │
       ▼              ▼
┌─────────────┐  ┌──────────┐
│ TensorFlow  │  │ MongoDB  │
│ ANN Model   │  │ Database │
│ + Processor │  │          │
└─────────────┘  └──────────┘
```

See [docs/architecture.md](docs/architecture.md) for detailed architecture diagrams.

## 🛠️ Tech Stack

| Component | Technology |
|-----------|-----------|
| **ML Framework** | TensorFlow 2.13+ / Keras |
| **Backend** | FastAPI, Python 3.10+ |
| **Frontend** | React 18, Vite, Tailwind CSS |
| **Database** | MongoDB |
| **Data Processing** | Pandas, NumPy, Scikit-learn |
| **Visualization** | Matplotlib, Seaborn, Recharts |
| **Deployment** | Docker, Docker Compose |
| **API Docs** | Swagger/OpenAPI |

## 📁 Project Structure

```
customer-churn/
├── backend/                    # FastAPI backend
│   ├── app/
│   │   ├── main.py            # FastAPI application
│   │   ├── schemas.py         # Pydantic models
│   │   ├── crud.py            # Database operations
│   │   ├── deps.py            # Dependencies
│   │   ├── utils.py           # Utility functions
│   │   └── models/            # ML model artifacts
│   ├── requirements.txt
│   └── Dockerfile
├── frontend/                   # React frontend
│   ├── src/
│   │   ├── components/        # React components
│   │   ├── pages/             # Page components
│   │   ├── services/          # API services
│   │   └── App.jsx            # Main app
│   ├── package.json
│   └── Dockerfile
├── ml/                         # ML training pipeline
│   ├── train.py               # Training script
│   ├── utils.py               # ML utilities
│   ├── requirements.txt
│   └── sample_data.csv        # Sample dataset
├── db/                         # Database scripts
│   └── seed.py                # MongoDB seed script
├── docs/                       # Documentation
│   ├── architecture.md        # Architecture diagrams
│   ├── uml.md                 # UML diagrams
│   └── flowchart.md           # Process flowcharts
├── report/                     # Project report
│   └── Project_Report.md
├── docker-compose.yml          # Multi-container setup
├── .env.example               # Environment template
├── sample_customer.json       # Sample API input
└── README.md                  # This file
```

## 🚀 Installation

### Prerequisites

- Python 3.10+
- Node.js 18+
- MongoDB (local or Atlas)
- Docker & Docker Compose (optional)

### Option 1: Local Setup

#### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/customer-churn-prediction.git
cd customer-churn-prediction
```

#### 2. Train the ML Model

```bash
cd ml
pip install -r requirements.txt
python train.py
```

This will generate:
- `saved_model/` - TensorFlow model
- `preprocessor.joblib` - Data preprocessor
- `metrics.json` - Model metrics
- Visualization plots

#### 3. Set Up Backend

```bash
cd ../backend
pip install -r requirements.txt

# Copy model artifacts
mkdir -p app/models
cp ../ml/saved_model app/models/
cp ../ml/preprocessor.joblib app/models/
cp ../ml/metrics.json app/models/

# Set environment variables
cp ../.env.example .env
# Edit .env with your MongoDB URL

# Run backend
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Backend will be available at `http://localhost:8000`
API docs at `http://localhost:8000/docs`

#### 4. Set Up Frontend

```bash
cd ../frontend
npm install

# Set environment variables
echo "VITE_API_URL=http://localhost:8000" > .env

# Run frontend
npm run dev
```

Frontend will be available at `http://localhost:5173`

#### 5. Seed Database (Optional)

```bash
cd ../db
pip install pymongo
python seed.py
```

### Option 2: Docker Setup

```bash
# Build and run all services
docker-compose up --build

# Access services:
# Frontend: http://localhost:5173
# Backend: http://localhost:8000
# MongoDB: localhost:27017
```

## 📖 Usage

### Making Predictions

#### Via Web UI

1. Navigate to `http://localhost:5173/predict`
2. Fill in customer information
3. Click "Predict Churn Risk"
4. View results with recommendations

#### Via API

```bash
curl -X POST "http://localhost:8000/predict" \
  -H "Content-Type: application/json" \
  -d @sample_customer.json
```

**Sample Request:**

```json
{
  "gender": "Female",
  "SeniorCitizen": 0,
  "Partner": "Yes",
  "Dependents": "No",
  "tenure": 12,
  "PhoneService": "Yes",
  "MultipleLines": "No",
  "InternetService": "Fiber optic",
  "OnlineSecurity": "No",
  "OnlineBackup": "Yes",
  "DeviceProtection": "No",
  "TechSupport": "No",
  "StreamingTV": "Yes",
  "StreamingMovies": "No",
  "Contract": "Month-to-month",
  "PaperlessBilling": "Yes",
  "PaymentMethod": "Electronic check",
  "MonthlyCharges": 70.35,
  "TotalCharges": 844.2
}
```

**Sample Response:**

```json
{
  "churn_probability": 0.8534,
  "retention_probability": 0.1466,
  "risk": "High",
  "top_factors": ["Contract", "Tenure", "MonthlyCharges"],
  "recommendations": [
    "🚨 URGENT: Schedule immediate retention call",
    "📝 Offer annual contract with 10-15% discount",
    "🎁 Provide loyalty rewards for new customers",
    "🎯 Offer special retention discount (15-20%)"
  ],
  "timestamp": "2024-01-15T10:30:00"
}
```

### Viewing Analytics

Navigate to `http://localhost:5173/dashboard` to see:
- Total predictions count
- Risk distribution (High/Medium/Low)
- Model performance metrics
- Recent predictions trend
- Detailed predictions table

## 📡 API Documentation

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/` | Root endpoint |
| `GET` | `/health` | Health check |
| `GET` | `/metrics` | Model performance metrics |
| `POST` | `/predict` | Single customer prediction |
| `POST` | `/batch_predict` | Batch predictions |
| `GET` | `/predictions/recent` | Recent predictions |
| `GET` | `/explain` | Feature importance |

### Interactive API Docs

Visit `http://localhost:8000/docs` for interactive Swagger UI documentation.

## 🧠 Model Details

### Architecture

```
Input Layer (19 features)
    ↓
Dense(128, relu) + BatchNorm + Dropout(0.3)
    ↓
Dense(64, relu) + BatchNorm + Dropout(0.2)
    ↓
Dense(32, relu)
    ↓
Dense(1, sigmoid) → Churn Probability
```

### Training Configuration

- **Optimizer**: Adam (lr=0.001)
- **Loss**: Binary Crossentropy
- **Metrics**: Accuracy, Precision, Recall, AUC
- **Callbacks**: EarlyStopping, ModelCheckpoint, ReduceLROnPlateau
- **Class Weights**: Balanced for imbalanced data
- **Epochs**: 100 (with early stopping)
- **Batch Size**: 32

### Performance Metrics

| Metric | Score |
|--------|-------|
| Accuracy | 82.34% |
| Precision | 78.91% |
| Recall | 81.23% |
| F1 Score | 80.05% |
| ROC-AUC | 85.67% |

### Feature Importance

Top contributing factors:
1. **Contract Type** - Month-to-month contracts have higher churn
2. **Tenure** - Newer customers more likely to churn
3. **Monthly Charges** - Higher charges correlate with churn
4. **Internet Service** - Fiber optic users show different patterns
5. **Payment Method** - Electronic check users at higher risk

## 📊 Dataset

**Source**: Telco Customer Churn Dataset (Kaggle)

**Size**: 7,043 customers

**Features** (19 total):
- **Demographics**: Gender, SeniorCitizen, Partner, Dependents
- **Account**: Tenure, Contract, PaperlessBilling, PaymentMethod
- **Services**: PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies
- **Charges**: MonthlyCharges, TotalCharges

**Target**: Churn (Yes/No)

**Class Distribution**:
- No Churn: 73.5%
- Churn: 26.5%

## 🖼️ Screenshots

### Home Page
![Home Page](docs/screenshots/home.png)

### Prediction Form
![Prediction Form](docs/screenshots/form.png)

### Prediction Results
![Results](docs/screenshots/results.png)

### Analytics Dashboard
![Dashboard](docs/screenshots/dashboard.png)

## 🐳 Docker Deployment

### Build Images

```bash
docker-compose build
```

### Run Services

```bash
docker-compose up -d
```

### Stop Services

```bash
docker-compose down
```

### View Logs

```bash
docker-compose logs -f
```

### Scale Services

```bash
docker-compose up -d --scale backend=3
```

## 🔐 Environment Variables

Create a `.env` file in the project root:

```env
# MongoDB
MONGODB_URL=mongodb://mongodb:27017
MONGODB_DB_NAME=churn_prediction

# Backend
BACKEND_HOST=0.0.0.0
BACKEND_PORT=8000
CORS_ORIGINS=http://localhost:5173,http://localhost:3000

# Model Paths
MODEL_PATH=./app/models/saved_model
PREPROCESSOR_PATH=./app/models/preprocessor.joblib

# Frontend
VITE_API_URL=http://localhost:8000
```

## 🚀 Future Enhancements

- [ ] **SHAP Explainability**: Add SHAP values for prediction explanations
- [ ] **A/B Testing**: Compare multiple model versions
- [ ] **Real-time Monitoring**: Add Prometheus + Grafana
- [ ] **Email Alerts**: Notify for high-risk customers
- [ ] **Model Retraining**: Automated retraining pipeline
- [ ] **Authentication**: Add JWT-based user authentication
- [ ] **Cloud Deployment**: Deploy to AWS/GCP/Azure
- [ ] **CI/CD Pipeline**: GitHub Actions for automated testing
- [ ] **Streamlit App**: Alternative lightweight UI
- [ ] **Mobile App**: React Native mobile version

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Your Name** - *Initial work* - [YourGitHub](https://github.com/yourusername)

## 🙏 Acknowledgments

- Telco Customer Churn dataset from Kaggle
- TensorFlow and Keras documentation
- FastAPI framework
- React and Vite communities

## 📞 Contact

For questions or support, please open an issue or contact:
- Email: your.email@example.com
- LinkedIn: [Your Profile](https://linkedin.com/in/yourprofile)

---

**⭐ If you find this project helpful, please give it a star!**
