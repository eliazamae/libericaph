from flask import Flask, request, jsonify
from flask_cors import CORS
import random
import datetime
from PIL import Image
import io
import base64

app = Flask(__name__)
CORS(app)

def mock_grade_coffee_bean(image_data):
    """Mock coffee bean grading function for Liberica beans"""
    
    # Simulate processing time
    import time
    time.sleep(1)
    
    # Mock grading criteria for Liberica beans
    grades = ['A', 'B', 'C', 'D']
    grade_weights = [0.15, 0.35, 0.35, 0.15]  # Realistic distribution
    
    # Mock premium vs non-premium classification
    is_premium = random.random() > 0.6  # 40% chance of premium
    
    # Generate mock scores
    grade = random.choices(grades, weights=grade_weights)[0]
    
    # Detailed scoring (0-100)
    size_score = random.randint(70, 100)
    color_score = random.randint(65, 100)
    defect_score = random.randint(60, 100)
    aroma_score = random.randint(70, 100)
    moisture_score = random.randint(75, 100)
    
    # Calculate overall score
    overall_score = (size_score + color_score + defect_score + aroma_score + moisture_score) / 5
    
    # Determine grade based on score
    if overall_score >= 90:
        grade = 'A'
    elif overall_score >= 80:
        grade = 'B'
    elif overall_score >= 70:
        grade = 'C'
    else:
        grade = 'D'
    
    return {
        'grade': grade,
        'overall_score': round(overall_score, 1),
        'is_premium': is_premium,
        'bean_type': 'Liberica',
        'detailed_scores': {
            'size': size_score,
            'color': color_score,
            'defects': defect_score,
            'aroma': aroma_score,
            'moisture': moisture_score
        },
        'characteristics': {
            'size_description': 'Large' if size_score > 85 else 'Medium' if size_score > 70 else 'Small',
            'color_description': 'Uniform' if color_score > 85 else 'Slightly uneven' if color_score > 70 else 'Uneven',
            'defect_description': 'Minimal' if defect_score > 85 else 'Few minor' if defect_score > 70 else 'Noticeable',
            'aroma_description': 'Rich' if aroma_score > 85 else 'Moderate' if aroma_score > 70 else 'Mild',
            'moisture_description': 'Optimal' if moisture_score > 85 else 'Acceptable' if moisture_score > 70 else 'High'
        },
        'timestamp': datetime.datetime.now().isoformat(),
        'recommendations': get_recommendations(grade, is_premium)
    }

def get_recommendations(grade, is_premium):
    """Get recommendations based on grade and premium status"""
    recommendations = []
    
    if grade in ['A', 'B']:
        recommendations.append("Suitable for specialty coffee markets")
        recommendations.append("Premium pricing recommended")
    elif grade == 'C':
        recommendations.append("Suitable for commercial blending")
        recommendations.append("Standard pricing")
    else:
        recommendations.append("Best for local markets")
        recommendations.append("Budget pricing")
    
    if is_premium:
        recommendations.append("Highlight premium Liberica characteristics")
        recommendations.append("Target specialty coffee buyers")
    else:
        recommendations.append("Focus on volume sales")
        recommendations.append("Consider processing improvements")
    
    return recommendations

@app.route('/api/grade-coffee', methods=['POST'])
def grade_coffee():
    try:
        data = request.get_json()
        
        if not data or 'image' not in data:
            return jsonify({'error': 'No image provided'}), 400
        
        # Decode base64 image (mock processing)
        image_data = data['image']
        
        # Mock grading
        result = mock_grade_coffee_bean(image_data)
        
        return jsonify(result)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/health', methods=['GET'])
def health_check():
    return jsonify({'status': 'healthy', 'service': 'KapeKaagapay API'})

@app.route('/api/bean-info', methods=['GET'])
def bean_info():
    """Get information about Liberica coffee beans"""
    return jsonify({
        'bean_type': 'Liberica',
        'description': 'Liberica coffee beans are known for their large size, unique flavor profile, and resistance to certain diseases.',
        'characteristics': {
            'size': 'Large to very large',
            'shape': 'Irregular, asymmetrical',
            'color': 'Greenish to brownish',
            'flavor': 'Floral, fruity, with woody notes'
        },
        'growing_regions': ['Philippines', 'Malaysia', 'Indonesia'],
        'premium_indicators': [
            'Uniform size and color',
            'Minimal defects',
            'Optimal moisture content (11-12%)',
            'Distinct aroma'
        ]
    })

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
