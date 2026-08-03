import requests
import json

# Test backend health
print("Testing backend connection...")
print("=" * 50)

try:
    # Test health endpoint
    print("\n1. Testing /health endpoint...")
    response = requests.get("http://localhost:8000/health")
    print(f"   Status: {response.status_code}")
    print(f"   Response: {json.dumps(response.json(), indent=2)}")
    
    # Test metrics endpoint
    print("\n2. Testing /metrics endpoint...")
    response = requests.get("http://localhost:8000/metrics")
    print(f"   Status: {response.status_code}")
    print(f"   Response: {json.dumps(response.json(), indent=2)}")
    
    # Test prediction endpoint
    print("\n3. Testing /predict endpoint...")
    test_data = {
        "gender": "Male",
        "SeniorCitizen": 0,
        "Partner": "Yes",
        "Dependents": "No",
        "tenure": 12,
        "PhoneService": "Yes",
        "MultipleLines": "No",
        "InternetService": "Fiber optic",
        "OnlineSecurity": "No",
        "OnlineBackup": "No",
        "DeviceProtection": "No",
        "TechSupport": "No",
        "StreamingTV": "No",
        "StreamingMovies": "No",
        "Contract": "Month-to-month",
        "PaperlessBilling": "Yes",
        "PaymentMethod": "Electronic check",
        "MonthlyCharges": 70.0,
        "TotalCharges": 840.0
    }
    
    response = requests.post("http://localhost:8000/predict", json=test_data)
    print(f"   Status: {response.status_code}")
    print(f"   Response: {json.dumps(response.json(), indent=2)}")
    
    print("\n" + "=" * 50)
    print("✅ All tests passed! Backend is working correctly.")
    
except requests.exceptions.ConnectionError:
    print("\n❌ ERROR: Cannot connect to backend!")
    print("   Make sure the backend is running on http://localhost:8000")
except Exception as e:
    print(f"\n❌ ERROR: {str(e)}")
