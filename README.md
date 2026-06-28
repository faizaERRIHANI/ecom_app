# 🛍️ Ecom App — Catalogue de Produits avec Flutter & Riverpod

Application mobile Flutter de gestion de catalogue de produits, développée dans le cadre du **Cas pratique N°3** du cours *"Bonnes pratiques de développement mobile avec Flutter"* — Mohamed Youssfi, ENSET Mohammedia, Université Hassan II de Casablanca.

## 📱 Fonctionnalités

- Affichage de tous les produits du catalogue
- Recherche de produits par mot-clé (nom)
- Ajout de produits au panier
- Visualisation du panier avec calcul du total à payer
- Sélection/désélection des produits du panier (checkbox)
- Suppression de produits du panier
- Badge dynamique sur l'icône panier indiquant le nombre d'articles

## 🏗️ Architecture

Le projet suit une architecture stricte en **4 couches**, conformément aux bonnes pratiques enseignées :
lib/
```
├── domain/              → Entités métier (Product)

├── data/                → Accès aux données (ProductsRepository)

├── application/

│    └── providers/      → Providers Riverpod (état et logique applicative)

└── ui/

├── pages/          → Écrans (ProductsPage, CardPage)

└── widgets/        → Sous-widgets réutilisables (Header, KeywordSearch, ProductsList)
```
### Schéma de l'architecture
```
UI Layer ──── Application Layer ──── Data Layer ──── Domain Layer

│

┌───────────┼────────────────┐

│           │                │
```
ProductsProviders  CardProvider  TotalAmountProvider

## 🛠️ Stack technique

- **Flutter** (SDK ^3.12.2)
- **flutter_riverpod** ^3.3.2 — gestion d'état avec l'API moderne `Notifier`/`NotifierProvider`
- Architecture en couches (Clean Architecture simplifiée)

> ⚠️ Note technique : avec Riverpod 3.x, `StateProvider` est considéré comme une API "legacy" et nécessite l'import `package:flutter_riverpod/legacy.dart`.

## 🚀 Installation

```bash
git clone https://github.com/faizaERRIHANI/ecom_app.git
cd ecom_app
flutter pub get
flutter run
```

## 📦 Modèle de données

Chaque produit (`Product`) possède :

| Champ | Type | Description |
|---|---|---|
| `id` | `int` | Identifiant unique |
| `name` | `String` | Nom du produit |
| `price` | `double` | Prix unitaire (MAD) |
| `quantity` | `int` | Quantité en stock |
| `photo` | `String` | Chemin de l'asset image |
| `selected` | `bool` | État de sélection dans le panier |

## 📂 Structure des providers Riverpod

| Provider | Type | Rôle |
|---|---|---|
| `productRepositoryProvider` | `Provider<ProductsRepository>` | Instance du repository |
| `allProductsProvider` | `Provider<List<Product>>` | Liste complète des produits |
| `searchKeywordStateProvider` | `StateProvider<String>` | Mot-clé de recherche courant |
| `searchProductsProvider` | `Provider<List<Product>>` | Produits filtrés |
| `cardProvider` | `NotifierProvider<CardNotifier, Set<Product>>` | État du panier |
| `totalAmountProvider` | `Provider<double>` | Total à payer |
| `countOfSelectedProductsProvider` | `Provider<int>` | Nombre d'articles dans le panier |

## 🎓 Crédits

Projet réalisé dans le cadre du cours de Mohamed Youssfi (ENSET Mohammedia) :
- 📺 [Repo de référence du cours](https://github.com/mohamedYoussfi/products-riverpod)

## 👤 Auteur

**Faiza Errihani**
