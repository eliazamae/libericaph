# KapeKaagapay Setup Instructions

## Backend Setup (Python Flask)

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Create a virtual environment:
   ```bash
   python -m venv venv
   ```

3. Activate the virtual environment:
   - Windows: `venv\Scripts\activate`
   - Mac/Linux: `source venv/bin/activate`

4. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

5. Run the Flask server:
   ```bash
   python app.py
   ```

The API will be available at `http://localhost:5000`

## Frontend Setup (Flutter)

1. Make sure you have Flutter installed on your system
2. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Features Implemented

### Backend (Python Flask)
- **Mock Coffee Grading API**: Simulates coffee bean grading for Liberica beans
- **Health Check Endpoint**: `/api/health`
- **Coffee Grading Endpoint**: `/api/grade-coffee` (POST)
- **Bean Information Endpoint**: `/api/bean-info`
- **Mock Grading Criteria**:
  - Size, Color, Defects, Aroma, Moisture scoring (0-100)
  - Grade calculation (A, B, C, D)
  - Premium vs Standard classification
  - Detailed characteristics and recommendations

### Frontend (Flutter)
- **Home Screen**: Main interface with coffee scanning options
- **Live Scanner Mode**: Camera-based scanning with overlay guides
- **Image Capture**: From camera or gallery
- **Grading Results**: Detailed grade display with scores and recommendations
- **API Integration**: Connects to Flask backend for grading
- **UI Components**:
  - Loading dialogs during processing
  - Grade result cards with visual indicators
  - Connection status indicator
  - Last scan results display

## API Endpoints

### POST /api/grade-coffee
Grades a coffee bean image (base64 encoded)

**Request:**
```json
{
  "image": "base64_encoded_image_string"
}
```

**Response:**
```json
{
  "grade": "A",
  "overall_score": 85.5,
  "is_premium": true,
  "bean_type": "Liberica",
  "detailed_scores": {
    "size": 88,
    "color": 85,
    "defects": 82,
    "aroma": 87,
    "moisture": 85
  },
  "characteristics": {
    "size_description": "Large",
    "color_description": "Uniform",
    "defect_description": "Minimal",
    "aroma_description": "Rich",
    "moisture_description": "Optimal"
  },
  "timestamp": "2025-12-28T23:26:00.000000",
  "recommendations": [
    "Suitable for specialty coffee markets",
    "Premium pricing recommended"
  ]
}
```

### GET /api/health
Health check endpoint

### GET /api/bean-info
Returns information about Liberica coffee beans

## Note
This is a UI prototype with mock grading functionality. The actual coffee bean grading model is not implemented. The grading results are randomly generated for demonstration purposes.
