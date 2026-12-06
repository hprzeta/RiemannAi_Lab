import time

debut = time.perf_counter()
print("Hello AI")
fin = time.perf_counter()

print(f"Temps d'exécution : {(fin - debut) * 1000:.4f} ms")

