from flask import Flask, request, jsonify
from PIL import Image
import torch
from transformers import ViTImageProcessor, ViTForImageClassification

MODEL_DIR = "/DATASET/gemma-3-1B-it-QAT-Q4_0.gguf"

app = Flask(__name__)

# 🔹 Charger le modèle une seule fois
processor = ViTImageProcessor.from_pretrained(MODEL_DIR)
model = ViTForImageClassification.from_pretrained(MODEL_DIR)
model.eval()

@app.route("/classify", methods=["POST"])
def classify():
    if "file" not in request.files:
        return jsonify({"error": "Aucun fichier envoyé"}), 400

    file = request.files["file"]
    image = Image.open(file).convert("RGB")
    inputs = processor(image, return_tensors="pt")

    with torch.no_grad():
        outputs = model(**inputs)
        probs = torch.softmax(outputs.logits, dim=1)

        # 🔹 Récupérer l’indice du label avec la plus haute probabilité
        idx = torch.argmax(probs).item()
        # 🔑 Utiliser directement la config du modèle pour récupérer le label
        label = model.config.id2label[idx]
        confidence = float(probs[0][idx].item() * 100)  # en pourcentage

        # Debug optionnel
        print("Logits :", outputs.logits)
        print("Probabilités :", probs)
        print("Index max :", idx)
        print("Label :", label)
        print("Confiance :", confidence)

    return jsonify({
        "label": label,       # "O" ou "R"
        "confidence": confidence  # déjà en %
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
