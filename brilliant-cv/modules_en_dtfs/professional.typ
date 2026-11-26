#import "@preview/brilliant-cv:3.2.0": cv-entry, cv-section

#cv-section("Professional Experience")

#cv-entry(
  title: [Data Engineer / Applied AI, Cloud Platform],
  society: [Daimler Truck AG], date: [02/2023 – Present], location: [Stuttgart, Germany],
  description: list(
    [Co-developed DigiAlfred, an analytics factory on Databricks, with a teammate. It turns a Jira request into a pull request with a tested, reviewed notebook. In an internal benchmark, expert effort per query fell from 14 h to 0.5 h (96% less); the pilot automated about 80% of routine coding, with human sign-off.],
    [Presented DigiAlfred, the Daimler Truck group’s first autonomous AI agent for data analytics, to senior management as a blueprint for agentic AI. Validation of repeatability and scaling is still underway.],
    [Designed and built scalable ELT pipelines for high-frequency vehicle telemetry on Azure Databricks using Python, PySpark and SQL. Evaluated cloud compute and storage costs, optimized pipelines and integrated CI/CD to save €470,000 annually.],
    [Automated testing and deployment in Azure DevOps, cutting deployment time from 2 h to 15 min.],
    [Built and led a center of expertise for real-world vehicle energy consumption. Regularly presented findings and AI strategy to senior management, explaining what the data meant for their decisions.],
  ),
)

#cv-entry(
  title: [Data Scientist & Simulation Engineer, HV/LV Systems],
  society: [Daimler Truck AG], date: [09/2019 – 01/2023], location: [Stuttgart, Germany],
  description: list([Combined physical models with time-series data in Python to evaluate energy consumption in high- and low-voltage vehicle systems.]),
)

#cv-entry(
  title: [Resident Engineer at Daimler],
  society: [Valeo Siemens eAutomotive GmbH], date: [02/2018 – 08/2019], location: [Stuttgart, Germany],
  description: list([Translated Daimler’s requirements for electric power electronics into validation plans for Valeo’s development engineers.]),
)