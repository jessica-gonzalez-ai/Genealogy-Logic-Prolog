# Genealogy & Logic Programming (Prolog)

A logic-based expert system developed in **Prolog** to model and query complex family relationships. This project demonstrates the power of the **Logical Programming Paradigm** in representing knowledge through facts and rules.

##  Overview
The system defines a knowledge base of a family tree and utilizes recursive rules to infer non-explicit relationships. It includes an interactive query interface for user exploration.

##  Logical Features
* **Knowledge Representation:** Facts defining gender (`mujer`, `hombre`) and direct lineage (`padre`, `madre`).
* **Inference Rules:** Logic predicates to determine relationships such as:
    * `progenitor`: Basic lineage.
    * `hijo_varon` / `hija`: Gender-specific offspring.
    * `hermano_o_hermana`: Sibling detection.
    * `primo`: Cousin relationships.
    * `abuelo`: Grandparent identification.
* **Interactive Interface:** Custom predicates (`consultar_padre`, `consultar_hermano`, etc.) that use input/output flow to interact with the user.

##  Technical Stack
* **Language:** Prolog (SWI-Prolog compatible).
* **Paradigm:** Logical Programming.

##  Academic Context
Developed for the **Programming Paradigms** course in the Artificial Intelligence Engineering program at **Instituto Tecnológico de La Paz**.
