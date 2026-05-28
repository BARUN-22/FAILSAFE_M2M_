from flask import Flask, request, jsonify
from transformers import pipeline

app = Flask(__name__)

classifier = pipeline(
    "sentiment-analysis",
    model="distilbert-base-uncased-finetuned-sst-2-english"
)

EMERGENCY_KEYWORDS = [

    "help",
    "fire",
    "accident",
    "emergency",
    "blood",
    "danger",
    "explosion",
    "attack",
    "injured",
    "earthquake",
    "flood",
    "gun",
    "kill",
    "hospital",
    "ambulance",
    "save me",
]

@app.route('/predict', methods=['POST'])
def predict():

    data = request.json

    text = data['message'].lower()


    for word in EMERGENCY_KEYWORDS:

        if word in text:

            return jsonify({

                "prediction": "Emergency",

                "confidence": 0.99,

                "source": "Keyword Detection"
            })


    result = classifier(text)[0]

    label = result['label']

    score = result['score']

    if label == "NEGATIVE":

        prediction = "Emergency"

    else:

        prediction = "Not Emergency"

    return jsonify({

        "prediction": prediction,

        "confidence": float(score),

        "source": "DistilBERT"
    })

if __name__ == '__main__':

    app.run(
        host="0.0.0.0",
        port=5000,
        debug=True
    )