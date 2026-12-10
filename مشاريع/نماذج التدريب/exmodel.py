import pickle
import numpy as np

with open('2L_NN.sav', 'rb') as f:
    model = pickle.load(f)

print("Model Information:")
print(f"  Type: {model.__class__.__name__}")
print(f"  Activation: {model.activation}")
print(f"  # Layers (total): {model.n_layers_}")
print(f"  # Outputs: {model.n_outputs_}")

# Weights
weights = model.coefs_

# Biases
biases = model.intercepts_

print("Number of layers (weights):", len(weights))
print("Number of layers (biases):", len(biases))

for i, w in enumerate(weights):
    # Save parameters to files for C++ to read
    print(f"Layer {i} weight shape:", w.shape)
    with open(f'الوزن.موجه', "w", encoding="utf-8") as f:
         f.write("[ 0 ")
         for row in weights[i]:
                # Format each row nicely
                row_str = " ".join(f"{x:12.8f}" for x in row)
                f.write(row_str + "\n")
         f.write(" ] ") 
for i, b in enumerate(biases):
    print(f"Layer {i} bias shape:", b.shape)
    with open(f'الانحياز.موجه', "w", encoding="utf-8") as f:
         f.write("[ 0 ")
         bias_str = " ".join(f"{x:12.8f}" for x in biases[i])
         f.write(bias_str + "\n")
         f.write(" ] ")    

print("\nParameters saved to .npy files.")
print("Layer dimensions:")
for i, (w, b) in enumerate(zip(weights, biases)):
    print(f"  Layer {i}: W {w.shape}, b {b.shape}")
