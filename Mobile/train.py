#!/usr/bin/env python3
"""
CLASSIFICATEUR O / R
Structure FIXE :
DATASET/
├── TRAIN/
│   ├── O/
│   └── R/
└── TEST/
    ├── O/
    └── R/
"""

import os
import sys
import torch
from PIL import Image
from torch.utils.data import Dataset
from transformers import (
    ViTImageProcessor,
    ViTForImageClassification,
    Trainer,
    TrainingArguments
)

# =========================
# CONFIG
# =========================
DATASET_DIR = "DATASET"
MODEL_DIR = "modele_OR"
LABEL2ID = {"O": 0, "R": 1}
ID2LABEL = {0: "O", 1: "R"}
MODEL_NAME = "facebook/deit-tiny-patch16-224"

# =========================
# DATASET CUSTOM
# =========================
class ORDataset(Dataset):
    def __init__(self, root_dir, processor):
        self.samples = []
        self.processor = processor

        for label_name, label_id in LABEL2ID.items():
            folder = os.path.join(root_dir, label_name)
            if not os.path.exists(folder):
                continue

            for file in os.listdir(folder):
                if file.lower().endswith((".png", ".jpg", ".jpeg", ".bmp")):
                    self.samples.append(
                        (os.path.join(folder, file), label_id)
                    )

        if len(self.samples) == 0:
            raise RuntimeError(f"Aucune image trouvée dans {root_dir}")

    def __len__(self):
        return len(self.samples)

    def __getitem__(self, idx):
        path, label = self.samples[idx]
        image = Image.open(path).convert("RGB")
        inputs = self.processor(image, return_tensors="pt")

        return {
            "pixel_values": inputs["pixel_values"].squeeze(0),
            "labels": torch.tensor(label)
        }

# =========================
# TRAIN
# =========================
def train_model():
    print("\n🚀 ENTRAÎNEMENT DU MODÈLE O / R\n")

    train_path = os.path.join(DATASET_DIR, "TRAIN")
    test_path  = os.path.join(DATASET_DIR, "TEST")

    if not os.path.exists(train_path) or not os.path.exists(test_path):
        print("❌ DATASET/TRAIN ou DATASET/TEST introuvable")
        return

    processor = ViTImageProcessor.from_pretrained(MODEL_NAME)

    train_ds = ORDataset(train_path, processor)
    test_ds  = ORDataset(test_path, processor)

    print(f"📂 Images TRAIN : {len(train_ds)}")
    print(f"📂 Images TEST  : {len(test_ds)}")

    model = ViTForImageClassification.from_pretrained(
        MODEL_NAME,
        num_labels=2,
        id2label=ID2LABEL,
        label2id=LABEL2ID,
        ignore_mismatched_sizes=True
    )

    args = TrainingArguments(
    output_dir=MODEL_DIR,
    per_device_train_batch_size=32,
    per_device_eval_batch_size=32,
    num_train_epochs=3,
    logging_steps=20,
    report_to="none",
    remove_unused_columns=False
)


    trainer = Trainer(
        model=model,
        args=args,
        train_dataset=train_ds,
        eval_dataset=test_ds
    )

    trainer.train()

    model.save_pretrained(MODEL_DIR)
    processor.save_pretrained(MODEL_DIR)

    print("\n✅ ENTRAÎNEMENT TERMINÉ\n")

# =========================
# PREDICTION
# =========================
def predict_image(image_path):
    print("\n🔍 PRÉDICTION IMAGE\n")

    if not os.path.exists(image_path):
        print("❌ Image introuvable")
        return

    processor = ViTImageProcessor.from_pretrained(MODEL_DIR)
    model = ViTForImageClassification.from_pretrained(MODEL_DIR)
    model.eval()

    image = Image.open(image_path).convert("RGB")
    inputs = processor(image, return_tensors="pt")

    with torch.no_grad():
        outputs = model(**inputs)
        probs = torch.softmax(outputs.logits, dim=1)

    idx = torch.argmax(probs).item()
    confidence = probs[0][idx].item() * 100

    print(f"📸 Image     : {image_path}")
    print(f"✅ Classe   : {ID2LABEL[idx]}")
    print(f"📊 Confiance: {confidence:.2f} %\n")

# =========================
# MAIN
# =========================
def main():
    if len(sys.argv) < 2:
        print("\nUsage:")
        print("  python train.py train")
        print("  python train.py predict image.jpg\n")
        return

    if sys.argv[1] == "train":
        train_model()
    elif sys.argv[1] == "predict":
        predict_image(sys.argv[2])
    else:
        print("❌ Commande inconnue")

if __name__ == "__main__":
    main()
