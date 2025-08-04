import torch
import torch.nn as nn
import os

class DemoModel(nn.Module):
    def __init__(self):
        super(DemoModel, self).__init__()
        self.linear = nn.Linear(10, 1)

    def forward(self, x):
        return self.linear(x)

# Save model
model = DemoModel()
os.makedirs("ml", exist_ok=True)
torch.save(model.state_dict(), "ml/demo_model.pth")
print("✅ Model saved at ml/demo_model.pth")
