SAVIA – INTERFACE MAPPING AGENT
Project Overview & Proposed Technical Approach
1. Overview
The Interface Mapping Agent is proposed as the fourth agent in SAVIA. Its purpose is to simplify the process of mapping fields between two systems, such as a source application and SAP.
Currently, analysts manually compare field names, identify matching fields, define transformation rules and document everything in an Excel template. This process takes time and can lead to errors.
The proposed agent will automate most of this work using Jira requirements, interface details and previous mapping specifications. It will generate a standard Excel mapping document and highlight uncertain mappings for human review instead of making assumptions.
 
2. Key Functionalities
Create New Mapping
- Read interface details and Jira requirements.
- Identify source and target fields.
- Suggest field mappings and transformation rules.
- Generate the standard Excel mapping template.
- Assign confidence levels and highlight uncertain fields.
Update Existing Mapping
- Compare an existing mapping document with new requirements.
- Identify newly added, modified and unchanged mappings.
- Generate an updated Excel document with clear status indicators.
Reformatting older mapping documents into a new template can be considered for a future release.
3. Inputs and Outputs
Inputs:
- Jira Epic ID and release information.
- Source system, target system and middleware details.
- SAP API information, if available.
- Source and target field lists or schemas.
- Previous mapping specification for update requests.
Knowledge Sources:
- Jira stories and requirements.
- Previously approved mapping specifications.
Output:
A standardized Excel mapping document containing field mappings, transformation rules, confidence levels and review status.
4. Key Rules and Validations
The agent must follow these rules to ensure reliable results:
- Never invent a field mapping. Uncertain fields must be flagged for human review.
- Validate that the selected Epic is related to an interface.
- Verify that linked stories belong to the correct release.
- Ensure mappings can be traced back to Jira requirements.
- Identify conflicting information between interface inputs and Jira requirements.
- Keep a human reviewer involved in approving uncertain mappings.
Open Discussion:
We need to decide how the agent should handle conflicting information. Should it stop processing or continue generating a draft while highlighting the conflicts?
5. Proposed Technical Approach
Rather than building everything from scratch, the plan is to follow the existing SAVIA agent architecture and reuse available components wherever possible.
Technology and Responsibilities:
Python – Core processing and mapping logic.
Pandas / OpenPyXL – Excel reading, comparison and generation.
Jira API – Retrieve requirements and stories.
LLM – Semantic field matching and transformation suggestions.
FastAPI – Backend API integration, if aligned with the existing architecture.
Existing SAVIA UI – User interaction and file uploads.
Code vs AI Approach
We should use Python for tasks that require exact and consistent results, such as Excel generation, exact field matching and comparing old and new specifications.
AI should be used where language understanding is required, such as identifying semantically similar fields, suggesting transformation rules and explaining mapping decisions.
This approach should help control costs while keeping the output consistent and easier to validate.
6. Proposed Development Phases
Phase 1 – Initial Integration
Add the fourth agent to the existing SAVIA interface and verify basic communication.
Phase 2 – Excel Processing
Implement Excel upload, template handling and output generation.
Phase 3 – Exact Matching
Introduce rule-based field matching using Python.
Phase 4 – AI-Based Matching
Add semantic matching, transformation suggestions and confidence-based validation.
Phase 5 – Update Functionality
Compare existing and new specifications and identify changes.
Phase 6 – Evaluation
Test against historical mapping specifications and measure accuracy.
7. Evaluation and Future Improvements
We should test the agent against previously approved mapping specifications to understand how accurately it identifies field mappings.
Future improvements may include:
- Saving human-approved corrections for future reuse.
- Improving matching accuracy using historical mapping examples..
- Tracking accuracy and the number of mappings requiring manual review.
9. Expected Outcome
The objective is to reduce the manual effort involved in interface mapping while improving consistency, traceability and review quality.
The agent will generate mapping specifications, suggest matches where appropriate and clearly highlight anything that requires human attention.
The initial focus should be on building a working version within the existing SAVIA architecture, validating it against real mapping examples and improving it based on team feedback.
Note: This is a proposed approach. The final architecture, implementation timeline and technology choices will be confirmed after reviewing the existing SAVIA codebase and project dependencies.
 
