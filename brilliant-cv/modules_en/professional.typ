// Imports
#import "@preview/brilliant-cv:3.2.0": cv-entry, cv-section

#cv-section("Work Experience")

#cv-entry(
  title: [Data Engineer / Applied AI, Cloud Platform],
  society: [Daimler Truck AG],
  date: [02/2023 – Present],
  location: [Stuttgart, Germany],
  description: list(
    [*Scalable ETL:* Built and maintained fault-tolerant PySpark pipelines on a Databricks lakehouse that ingest high-frequency fleet telemetry; retuning Spark and the storage layout cut compute cost by €470k a year.],
    [*Reliable datasets for analytics and ML:* Turned raw structured and unstructured sources into the canonical datasets Product, Finance, and research teams query directly, and packaged the same data for downstream model training.],
    [*EDA and data quality:* Explored raw telemetry with pandas and NumPy to find trends and anomalies, then moved those checks into the ingestion layer so faulty logs are caught before they reach any model.],
    [*Data engineering that feeds AI:* Took a retrieval-augmented (RAG) assistant from prototype to a service 50+ engineers use daily, ingesting codebases into vector stores and setting the bar for when its answers were good enough to ship.],
    [*SQL modeling and standards:* Designed database schemas and SQL transforms next to the analysts who use them, and wrote the testing and review standards new hires onboard against.],
  ),
  tags: ("Python", "SQL", "ETL", "PySpark", "EDA", "Data Modeling", "AI/ML"),
)

#cv-entry(
  title: [Simulation Engineer (Synthetic Data Generation)],
  society: [Daimler Truck AG],
  date: [09/2019 – 01/2023],
  location: [Stuttgart, Germany],
  description: list(
    [Wrote Python simulation frameworks pairing physical models with large-scale data to validate complex electrical systems, and turned engineering requirements into datasets research teams could act on.],
  ),
)

#cv-entry(
  title: [Resident Engineer (Customer-Facing, System Integration)],
  society: [Valeo Siemens eAutomotive GmbH],
  date: [02/2018 – 08/2019],
  location: [Stuttgart, Germany],
  description: list(
    [Worked on-site at the customer (Daimler) as the technical link between their engineers and Valeo development, running workshops and translating requirements through commissioning milestones.],
  ),
)
