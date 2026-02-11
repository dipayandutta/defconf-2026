# Image-Based Linux: composer-cli, OSTree & bootc

Modern image-based operating systems provide atomic upgrades, immutability, rollback capability, and container-native deployment models.  

This repository demonstrates how to build, manage, and deploy image-based Linux systems using:

- **composer-cli** (Image Builder)
- **OSTree** (Versioned filesystem tree)
- **bootc** (Bootable container images)

---

#  Overview

| Component      | Purpose |
|---------------|----------|
| composer-cli  | Build custom OS images (qcow2, ami, edge-container, etc.) |
| OSTree        | Git-like versioned filesystem for atomic upgrades |
| bootc         | Run bootable OS images from OCI containers |

---
#  Traditional Linux vs Image-Based Linux

| Traditional Linux | Image-Based Linux |
|------------------|-------------------|
| Package-by-package updates | Full image deployment |
| Configuration drift possible | Immutable base |
| Hard rollback | Atomic rollback |
| Manual state tracking | Versioned commits |

---
#  Architecture


flowchart LR
    A[Blueprint TOML] --> B[composer-cli]
    B --> C[OS Image]
    C --> D[OSTree Commit]
    D --> E[Edge Device / VM]
    C --> F[OCI Image]
    F --> G[bootc System]

