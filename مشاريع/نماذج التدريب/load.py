import joblib

model_file = "2L_NN.sav"
model = joblib.load(model_file)

print("Model loaded successfully!")
print("Model type:", type(model))

print(model)


print("Model parameters:")
print(model.get_params())


# Weights
weights = model.coefs_

# Biases
biases = model.intercepts_

print("Number of layers (weights):", len(weights))
print("Number of layers (biases):", len(biases))

for i, w in enumerate(weights):
    print(f"Layer {i} weights shape:", w.shape)
    print(w)

for i, b in enumerate(biases):
    print(f"Layer {i} bias shape:", b.shape)
    print(b)

