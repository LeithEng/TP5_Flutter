# TP5 - Gestion d'état avec MVVM et BLoC

Application Flutter de citations inspirantes utilisant l'API [ZenQuotes](https://zenquotes.io/api/quotes).

## Objectif

Comparer deux architectures de gestion d'état : **MVVM** et **BLoC**.

## 🏗️ Architectures implémentées

### Branche `master` - MVVM (Model-View-ViewModel)

**Structure :**
```
UI → ViewModel → Repository → Service → API
```

**Composants :**
- **Model** : Structure de données (`Quote`)
- **View** : Interface utilisateur (widgets Flutter)
- **ViewModel** : Gère l'état avec `ChangeNotifier` et `notifyListeners()`
- **Repository** : Logique métier (tri, filtrage)
- **Service** : Appels HTTP

### Branche `bloc` - BLoC (Business Logic Component)

**Structure :**
```
UI → Event → BLoC → Repository → Service → API
     ↑              ↓
     └── State ─────┘
```

**Composants :**
- **Event** : Actions déclenchées par l'UI (`LoadQuotesEvent`)
- **State** : États de l'application (`Initial`, `Loading`, `Loaded`, `Error`)
- **BLoC** : Traite les événements et émet les états
- **Repository** : Logique métier (tri par auteur, top 10)
- **Service** : Appels HTTP avec proxy CORS pour le web


## Comparaison MVVM vs BLoC

| Critère | MVVM | BLoC |
|---------|------|------|
| **Complexité** | Simple, intuitif | Plus strict, structuré |
| **Flux de données** | Bidirectionnel | Unidirectionnel |
| **Réactivité** | `notifyListeners()` | Streams |
| **Testabilité** | Bonne | Excellente |
| **Cas d'usage** | Petits/moyens projets | Applications complexes |

## Conclusion

Ce TP nous a permis de comparer deux architectures majeures de gestion d'état dans Flutter : **MVVM** et **BLoC**.

### MVVM
- Architecture simple et intuitive, idéale pour débuter
- Utilise `Provider` et `ChangeNotifier` pour la réactivité
- Le ViewModel gère l'état et notifie directement la vue
- Couplage plus direct entre la logique et l'état

### BLoC
- Architecture plus stricte avec **séparation claire** : Events → BLoC → States
- Flux unidirectionnel prévisible
- Utilise des **Streams** pour une gestion réactive
- Meilleure **testabilité** grâce à la séparation Events/States
- Plus adapté aux **applications complexes**

### Points communs
Les deux architectures :
- Séparent la logique métier de l'UI
- Utilisent le pattern **Repository** pour l'accès aux données
- Gardent le **Service** pour les appels API
- Améliorent la **maintenabilité** et la **réutilisabilité** du code

### Choix d'architecture
- **MVVM** : Projets petits/moyens, équipes débutantes, développement rapide
- **BLoC** : Applications d'entreprise, logique complexe, équipes expérimentées

Les deux approches offrent une meilleure structure que le `setState()` classique et permettent de créer des applications Flutter **scalables** et **maintenables**.
