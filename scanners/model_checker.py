import json
import os
import torch

result = {"model_valid": False, "message": ""}

try:
    state_dict = torch.load("ml/demo_model.pth")
    if isinstance(state_dict, dict):
        result["model_valid"] = True
        result["message"] = "Model structure is valid and loadable."
    else:
        result["message"] = "Model file format is unexpected."
except Exception as e:
    result["message"] = f"Failed to load model: {str(e)}"

os.makedirs("output", exist_ok=True)
with open("output/model-check.json", "w") as f:
    json.dump(result, f, indent=2)

print("🔎 Model validation complete.")
