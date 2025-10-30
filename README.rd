## 🎯 Objectif du dépôt

Ce dépôt rassemble un mini-parcours pratique sur les **Transformers** autour de deux axes :

1. **TP 5.1 – Exercice de grammaire par transformeur**
   Désambiguïser la nature d’un **mot cible** (nom ou verbe) dans des phrases anglaises naturelles (dataset *noun-verb* de Google Research). Le TP couvre :

   * Prétraitement, embeddings (GloVe), construction des lots
   * Rappel BRNN puis passage à une **architecture Transformer** (attention, multi-head, scaled dot-product)
   * Entraînement et évaluation d’un **classifieur binaire** (NOUN vs VERB), analyse d’erreurs et exemples ambigus.

2. **TP 5.2 – Inférence avec des modèles pré-entraînés**
   Découverte et utilisation de l’écosystème **Hugging Face** :

   * Parcours des **pipelines** (ex. `question-answering`, `fill-mask`, `text-generation`, `token-classification`)
   * Filtrage et sélection de modèles pré-entraînés (BERT/Roberta, etc.)
   * **Génération d’images** via des modèles de type Stable Diffusion (**Openjourney**) et prompts stylisés (ex. style d’Hergé)
   * Bonnes pratiques de **démo reproductible** (CPU/GPU Colab, installation, seeds, visualisations).

> **Compétences mises en avant :** Prétraitement NLP, embeddings, compréhension et implémentation de l’**attention** (scaled dot-product, multi-head), mise en place d’un **classifieur Transformer**, usage raisonné de **modèles pré-entraînés** (texte & image), instrumentation, métriques et visualisations.

---

## 📂 Contenu

* `TP_5_1_énoncé.ipynb` — **Grammaire par Transformer (énoncé)**
  Contexte, rappel théorique (attention/multi-head), consignes de prétraitement et d’entraînement, objectifs de métriques.

* `TP_5_1_solution.ipynb` — **Grammaire par Transformer (solution)**
  Pipeline complet : embeddings **GloVe**, préparation du mot cible, architecture **Transformer** pour classification binaire **NOUN vs VERB**, entraînement/validation, interprétation d’erreurs.

* `TP_5_2_énoncé.ipynb` — **Inférence avec modèles pré-entraînés (énoncé)**
  Introduction à **Hugging Face** : recherche de modèles, **pipelines** (QA, fill-mask, text-gen, token-class), et **génération d’images** (Openjourney / Stable Diffusion) avec prompts guidés (ex. “style Hergé”).

---

## 🧰 Stack & bibliothèques

* **Python 3**, **Jupyter Notebooks**
* **PyTorch** / (ou) **Transformers** (Hugging Face) selon les sections
* **GloVe** (embeddings), **pandas**, **numpy**, **matplotlib**
* **huggingface/transformers** & **diffusers** (pipelines texte & image)
* Optionnel : **torchmetrics** pour les métriques, **scikit-learn** pour utilitaires



## 📊 Résultats & insights

* **NLP (TP 5.1)** : les **Transformers** gèrent mieux les dépendances longues que les RNN classiques ; amélioration mesurable de l’accuracy/F1 sur la désambiguïsation **NOUN vs VERB** ; les erreurs se concentrent sur des contextes trop courts ou des constructions syntaxiques rares.
* **Pipelines (TP 5.2)** : la **QA extractive** fonctionne bien lorsque la réponse est **présente textuellement** dans le contexte ; `fill-mask` révèle les biais et connaissances implicites ; en image, les prompts et la graine influencent fortement le rendu.

*(Les valeurs exactes dépendent des runs & modèles choisis ; les notebooks tracent courbes et exemples.)*

