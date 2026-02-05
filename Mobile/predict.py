import torch
from transformers import ViTImageProcessor, ViTForImageClassification
from PIL import Image
import os

class DeiTClassifier:
    def __init__(self, model_path="./deit_tiny_model"):
        """
        Charge le modèle entraîné
        Args:
            model_path: chemin vers le dossier du modèle sauvegardé
        """
        print(f"🔧 Chargement du modèle depuis: {model_path}")
        
        # Charger le processeur et le modèle
        self.processor = ViTImageProcessor.from_pretrained(model_path)
        self.model = ViTForImageClassification.from_pretrained(model_path)
        
        # Mettre en mode évaluation (désactive dropout, etc.)
        self.model.eval()
        
        # Afficher les informations du modèle
        print(f"✅ Modèle chargé: {self.model.config.model_type}")
        print(f"🏷️ Classes: {self.model.config.id2label}")
        print(f"📊 Nombre de classes: {self.model.config.num_labels}")
    
    def predict(self, image_path):
        """
        Prédit la classe d'une image
        Args:
            image_path: chemin vers l'image
        Returns:
            dict: prédiction avec classe, probabilités et confidence
        """
        # Ouvrir et convertir l'image
        image = Image.open(image_path).convert("RGB")
        
        # Prétraiter l'image
        inputs = self.processor(images=image, return_tensors="pt")
        
        # Faire la prédiction (pas de calcul de gradient)
        with torch.no_grad():
            outputs = self.model(**inputs)
            logits = outputs.logits
            probabilities = torch.nn.functional.softmax(logits, dim=-1)
        
        # Récupérer les résultats
        predicted_class_idx = torch.argmax(probabilities, dim=-1).item()
        confidence = probabilities[0][predicted_class_idx].item()
        predicted_class = self.model.config.id2label[predicted_class_idx]
        
        # Récupérer toutes les probabilités
        all_probs = {
            self.model.config.id2label[i]: float(probabilities[0][i])
            for i in range(self.model.config.num_labels)
        }
        
        return {
            "class": predicted_class,
            "confidence": confidence,
            "all_probabilities": all_probs,
            "class_id": predicted_class_idx
        }
    
    def predict_batch(self, image_paths):
        """
        Prédit plusieurs images à la fois
        Args:
            image_paths: liste de chemins d'images
        Returns:
            list: prédictions pour chaque image
        """
        images = [Image.open(path).convert("RGB") for path in image_paths]
        
        # Prétraiter toutes les images
        inputs = self.processor(images=images, return_tensors="pt")
        
        # Prédiction batch
        with torch.no_grad():
            outputs = self.model(**inputs)
            probabilities = torch.nn.functional.softmax(outputs.logits, dim=-1)
        
        predictions = []
        for i, probs in enumerate(probabilities):
            predicted_class_idx = torch.argmax(probs).item()
            confidence = probs[predicted_class_idx].item()
            
            predictions.append({
                "image": image_paths[i],
                "class": self.model.config.id2label[predicted_class_idx],
                "confidence": confidence,
                "class_id": predicted_class_idx
            })
        
        return predictions
    
    def predict_pil_image(self, pil_image):
        """
        Prédit depuis une image PIL déjà chargée
        Args:
            pil_image: objet PIL.Image
        """
        if pil_image.mode != "RGB":
            pil_image = pil_image.convert("RGB")
        
        inputs = self.processor(images=pil_image, return_tensors="pt")
        
        with torch.no_grad():
            outputs = self.model(**inputs)
            probabilities = torch.nn.functional.softmax(outputs.logits, dim=-1)
        
        predicted_class_idx = torch.argmax(probabilities, dim=-1).item()
        confidence = probabilities[0][predicted_class_idx].item()
        
        return {
            "class": self.model.config.id2label[predicted_class_idx],
            "confidence": confidence,
            "class_id": predicted_class_idx
        }

# ------------------------------------------------------------
# EXEMPLE D'UTILISATION
# ------------------------------------------------------------

if __name__ == "__main__":
    # 1. Initialiser le classifieur
    classifier = DeiTClassifier(model_path="./deit_tiny_model")
    
    # 2. Prédire une seule image
    print("\n🔍 Prédiction d'une image:")
    result = classifier.predict("chemin/vers/ton/image.jpg")
    print(f"   Classe: {result['class']}")
    print(f"   Confiance: {result['confidence']:.2%}")
    print(f"   Toutes les probabilités:")
    for class_name, prob in result['all_probabilities'].items():
        print(f"     {class_name}: {prob:.2%}")
    
    # 3. Prédire plusieurs images
    print("\n📚 Prédiction batch:")
    image_list = ["image1.jpg", "image2.jpg", "image3.jpg"]
    batch_results = classifier.predict_batch(image_list)
    
    for res in batch_results:
        print(f"   {os.path.basename(res['image'])}: {res['class']} ({res['confidence']:.2%})")
    
    # 4. Utiliser avec une image PIL
    print("\n🎨 Prédiction depuis PIL Image:")
    from PIL import Image
    pil_img = Image.open("image4.jpg")
    pil_result = classifier.predict_pil_image(pil_img)
    print(f"   Classe: {pil_result['class']} ({pil_result['confidence']:.2%})")