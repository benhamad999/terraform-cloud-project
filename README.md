# Terraform & CI/CD - AWS Cloud Infrastructure

## 1. Presentation

Ce projet consiste à concevoir et déployer une infrastructure Cloud sur
Amazon Web Services (AWS), en utilisant Terraform pour l'Infrastructure
as Code (IaC) et GitHub Actions pour automatiser les contrôles CI/CD.

L'objectif est de construire une infrastructure modulaire, sécurisée,
évolutive et reproductible.

## 2. Objectifs

-   Automatiser le provisionnement AWS avec Terraform.
-   Organiser le code en modules réutilisables.
-   Créer une architecture réseau répartie sur deux Availability Zones.
-   Héberger une application Web derrière un Application Load Balancer.
-   Assurer la haute disponibilité avec EC2 Auto Scaling.
-   Utiliser une base PostgreSQL privée.
-   Utiliser Amazon S3 pour le stockage.
-   Automatiser les contrôles Terraform avec GitHub Actions.
-   Analyser la configuration avec Checkov.

## 3. Technologies

  Technologie                 Utilisation
  --------------------------- -----------------------------------
  AWS                         Infrastructure Cloud
  Terraform                   Infrastructure as Code
  Git / GitHub                Gestion du code source
  GitHub Actions              Automatisation CI/CD
  Checkov                     Analyse de sécurité IaC
  EC2                         Instances applicatives
  Application Load Balancer   Répartition du trafic
  Auto Scaling                Gestion automatique des instances
  VPC                         Réseau virtuel
  RDS PostgreSQL              Base de données
  S3                          Stockage

## 4. Architecture AWS

L'architecture Terraform comprend les composants suivants :

-   Un VPC réparti sur deux Availability Zones.
-   Des subnets publics pour le Load Balancer.
-   Des subnets privés pour les instances EC2.
-   Des subnets privés pour la base de données.
-   Un Internet Gateway.
-   Un Application Load Balancer.
-   Un Auto Scaling Group.
-   Une base de données RDS PostgreSQL privée.
-   Un bucket Amazon S3.

## 5. Structure du projet

``` text
terraform-cloud-project/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── bootstrap/
│   └── backend/
├── environments/
│   └── dev/
├── modules/
│   ├── network/
│   ├── security/
│   ├── load-balancer/
│   ├── compute/
│   ├── database/
│   └── storage/
├── docs/
├── scripts/
├── .gitignore
└── README.md
```

## 6. Modules Terraform

  Module          Responsabilité
  --------------- -----------------------------------------
  network         Création du VPC et des subnets
  security        Configuration des Security Groups
  load-balancer   Création de l'Application Load Balancer
  compute         EC2, Launch Template et Auto Scaling
  database        Déploiement de RDS PostgreSQL
  storage         Création du bucket S3

Cette organisation facilite la maintenance, la réutilisation et
l'évolution de l'infrastructure.

## 7. Pipeline CI/CD

GitHub Actions exécute automatiquement les contrôles suivants lors d'un
push sur `main` ou d'une Pull Request vers `main` :

1.  Checkout du dépôt.
2.  Installation de Terraform.
3.  Vérification du format avec `terraform fmt -check -recursive`.
4.  Initialisation avec `terraform init -backend=false`.
5.  Validation avec `terraform validate`.
6.  Analyse de sécurité avec Checkov.

Les deux premières exécutions du workflow Terraform CI ont été terminées
avec succès.

**Important :** le pipeline actuel effectue des contrôles et une analyse
de sécurité. Il ne lance pas automatiquement `terraform plan` ni
`terraform apply`.

Checkov utilise actuellement l'option `--soft-fail`. Un workflow réussi
ne signifie donc pas nécessairement qu'aucune recommandation de sécurité
n'a été détectée.

## 8. Prérequis

-   Terraform
-   AWS CLI
-   Git
-   Un compte AWS avec les permissions nécessaires
-   Un compte GitHub

Avant un déploiement, il faut configurer les identifiants AWS, le
backend S3 et les variables Terraform requises.

Ne jamais publier les clés AWS, les mots de passe, les fichiers
`terraform.tfstate` ou les fichiers de variables sensibles dans GitHub.

## 9. Commandes Terraform

Depuis le dossier `environments/dev` :

``` bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Après vérification du plan et autorisation explicite, le déploiement
peut être lancé avec :

``` bash
terraform apply
```

Pour supprimer les ressources gérées par Terraform, après vérification
de l'état et des dépendances :

``` bash
terraform destroy
```

**Attention :** les ressources AWS peuvent générer des coûts pendant
leur utilisation.

## 10. Sécurité

Les mesures de sécurité configurées ou prévues dans le projet
comprennent :

-   Séparation des subnets publics et privés.
-   Restriction des accès avec les Security Groups.
-   Accès à la base de données limité aux ressources applicatives.
-   Chiffrement du stockage S3.
-   Protection du Terraform Remote State.
-   Exclusion des fichiers sensibles avec `.gitignore`.
-   Analyse de la configuration Terraform avec Checkov.

## 11. Tests et validation

Les vérifications réalisées comprennent :

-   Validation du format Terraform.
-   Initialisation des providers.
-   Validation de la configuration Terraform.
-   Exécution réussie du workflow GitHub Actions.
-   Exécution de l'analyse Checkov dans le pipeline.
-   Déploiement de l'infrastructure AWS et test d'accès à l'application
    via le Load Balancer.

Les captures d'écran et les résultats détaillés des tests seront
regroupés dans le dossier `docs/`.

## 12. Conclusion

Ce projet met en pratique les concepts de Cloud Computing,
Infrastructure as Code, automatisation CI/CD, sécurité et haute
disponibilité sur AWS.

Il démontre comment Terraform et GitHub Actions peuvent être utilisés
pour concevoir, contrôler et gérer une infrastructure Cloud de manière
structurée et reproductible.

------------------------------------------------------------------------

**Projet :** Conception et déploiement automatisé d'une plateforme Cloud
complète\
**Cloud Provider :** Amazon Web Services (AWS)\
**Infrastructure as Code :** Terraform\
**CI/CD :** GitHub Actions
