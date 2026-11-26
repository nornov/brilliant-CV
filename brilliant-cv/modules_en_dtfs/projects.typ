#import "@preview/brilliant-cv:3.2.0": cv-section, cv-entry

#cv-section("Key Projects")

#cv-entry(
  society: [DigiAlfred – Analytics Factory], title: [Development and runtime harness design], date: [2026], location: [Daimler Truck],
  description: list(
    [Separated proposals from execution in a 12-stage workflow. Nine Genie Code agents propose work, with specialist roles for orchestration, time-series libraries, signal discovery and independent code review.],
    [Used deterministic controllers on a pinned cluster to accept or reject proposals after every stage. Bounded retries limit rework; a signed durable store preserves run state for reporting.],
  ),
)

#cv-entry(
  society: [Internal repository assistant], title: [Retrieval-augmented generation (RAG)], date: [], location: [Daimler Truck],
  description: list([Built a LangChain chatbot that lets engineers query internal GitHub repositories during onboarding and look up how existing code works.]),
)