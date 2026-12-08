# Leçon 00-01 « Dev Environment » : résumé et commandes Linux

Source : cours `ai-engineering-from-scratch`, phase 00, leçon 01. Les commandes Git sont dans `git_doc.md`.

---

## 1. Les 4 couches

On installe de bas en haut : chaque couche dépend de celle du dessous.

| Couche | Rôle | Sur PC1 | Au travail (WSL) |
| :--- | :--- | :--- | :--- |
| 4. Bibliothèques IA | calculer, entraîner | `torch 2.6.0+cu124` | `torch 2.6.0+cpu` |
| 3. Langages | exécuter le code | Python 3.12, Node 22, Rust | Python 3.12 |
| 2. Gestionnaires de paquets | installer et isoler | `uv`, `cargo` | `uv` |
| 1. Système | base | Ubuntu, `git`, `nano`, pilote NVIDIA | WSL, `git`, sans carte NVIDIA |

Non vérifiés : `pnpm` (leçons TypeScript) et Julia (facultatif).

---

## 2. Se repérer et lire

```bash
pwd                      # où suis-je ?
ls                       # contenu du dossier
cd ~/RiemannAi_Lab       # aller dans un dossier (~ = mon dossier personnel)
cd ..                    # remonter d'un niveau
bat fichier              # afficher un fichier avec numéros de lignes
wc -l fichier            # compter les lignes
grep -n 'mot' fichier    # chercher un mot, avec le numéro de ligne
grep -v 'mot' fichier    # garder les lignes qui NE contiennent PAS le mot
find ~ -name '*.py'      # chercher des fichiers
diff ancien nouveau      # comparer deux fichiers
```

## 3. Enchaîner les commandes

| Signe | Sens | Exemple |
| :--- | :--- | :--- |
| `a && b` | b seulement si a réussit | `cd ~/RiemannAi_Lab && ls` |
| `a ; b` | b dans tous les cas | `ls ; pwd` |
| `a \|\| b` | b seulement si a échoue | `command -v uv \|\| echo ABSENT` |
| `a \| b` | la sortie de a entre dans b | `ls \| wc -l` |
| `> fichier` | écrit et **écrase** | `uv pip freeze > liste.txt` |
| `>> fichier` | ajoute à la fin | `echo 'ligne' >> ~/.bashrc` |

* Coller dans le terminal : **Ctrl+Maj+V**. Annuler une commande : **Ctrl+C**.

## 4. Shell et alias

```bash
cp ~/.bashrc ~/.bashrc.bak      # toujours sauvegarder avant de modifier
source ~/.bashrc                # recharger la configuration
type -t zetaai                  # alias, function, file... ?
command -v uv                   # chemin d'un programme
```

| Alias | Rôle |
| :--- | :--- |
| `zetaai` | active le `.venv` d'IA ZETA |
| `zetaaidev` | session tmux d'écriture (3 fichiers dans `nano`) |
| `zetaaiexec` | session tmux d'exécution (`ipython` au milieu) |
| `zetaailist` | liste les exercices et les sessions |
| `zetaaikill` | ferme les sessions IA de l'exercice |

**tmux :** `Ctrl+B` puis `D` pour sortir sans fermer, `Ctrl+B` puis une flèche pour changer de panneau, `tmux ls` pour lister.
**nano :** `Ctrl+O` enregistrer, `Ctrl+X` quitter.

## 5. Installer les outils

```bash
sudo apt update && sudo apt install -y build-essential git curl wget unzip

# uv (Python)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

`curl ... | sh` exécute un script téléchargé : uniquement depuis le site officiel de l'outil.

## 6. Environnement Python

```bash
cd ~/RiemannAi_Lab
uv venv --python 3.12 .venv
uv pip install --python .venv/bin/python -r requirements.txt

# torch : PC1 (carte NVIDIA)
uv pip install --python .venv/bin/python --torch-backend=cu124 torch==2.6.0 torchvision==0.21.0 torchaudio==2.6.0
# torch : PC du travail (sans carte)
uv pip install --python .venv/bin/python --torch-backend=cpu torch==2.6.0 torchvision==0.21.0 torchaudio==2.6.0
```

## 7. Vérifier

```bash
nvidia-smi                                   # la carte et son pilote (PC1)
python -c "import torch; print(torch.__version__, torch.cuda.is_available())"
python3 hello.py                             # Python
npx tsx hello.ts                             # TypeScript
rustc hello.rs -o /tmp/hello && /tmp/hello   # Rust

# Contrôle officiel de la leçon
zetaai && cd ~/ai-engineering-from-scratch && python3 phases/00-setup-and-tooling/01-dev-environment/code/verify.py --route beginner
```

---

*Mis à jour le 08/12/2026 — 112 lignes.*
