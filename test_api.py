import requests
import json
import base64

def test_api():
    base_url = "http://localhost:5000/api"
    
    # Test health endpoint
    print("=== Testing Health Endpoint ===")
    try:
        response = requests.get(f"{base_url}/health")
        print(f"Status: {response.status_code}")
        print(f"Response: {response.json()}")
    except Exception as e:
        print(f"Error: {e}")
    
    print("\n=== Testing Bean Info Endpoint ===")
    try:
        response = requests.get(f"{base_url}/bean-info")
        print(f"Status: {response.status_code}")
        print(f"Response: {json.dumps(response.json(), indent=2)}")
    except Exception as e:
        print(f"Error: {e}")
    
    print("\n=== Testing Coffee Grading Endpoint ===")
    # Create a mock base64 image (just for testing)
    mock_image = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=="
    
    try:
        response = requests.post(
            f"{base_url}/grade-coffee",
            json={"image": mock_image}
        )
        print(f"Status: {response.status_code}")
        print(f"Response: {json.dumps(response.json(), indent=2)}")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    test_api()
