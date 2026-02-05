from fastapi import FastAPI, File, UploadFile
from PIL import Image
import torch
from transformers import ViTImageProcessor, ViTForImageClassification
import io

MODEL_DIR = "modele_OR"
ID2LABEL = {0: "O", 1: "R"}

app = FastAPI(title="OR Classifier API")

# Charger modèle UNE SEULE FOIS
processor = ViTImageProcessor.from_pretrained(MODEL_DIR)
model = ViTForImageClassification.from_pretrained(MODEL_DIR)
model.eval()

@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    image_bytes = await file.read()
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    inputs = processor(image, return_tensors="pt")

    with torch.no_grad():
        outputs = model(**inputs)
        probs = torch.softmax(outputs.logits, dim=1)

    idx = torch.argmax(probs).item()

    return {
        "class": ID2LABEL[idx],
        "confidence": round(probs[0][idx].item() * 100, 2)
    }
