# Research: Get Started with RAG on PostgreSQL

## Summary

This template is a deployable web RAG application built around Azure Container Apps and Azure Database for PostgreSQL Flexible Server.

The main application flow is:

1. The React/Fluent UI sends a question to a Python/FastAPI backend.
2. In advanced mode, an Azure OpenAI chat model rewrites the question and optionally emits brand or price filters.
3. Azure OpenAI creates an embedding for the rewritten query.
4. PostgreSQL performs full-text search and pgvector similarity search.
5. Results from both searches are combined with Reciprocal Rank Fusion (RRF).
6. The original question and retrieved rows are sent to the chat model to generate the answer.

The application has a simpler development flow that skips query rewriting and can operate with text search, vector search, or hybrid search.

## Key implementation evidence

- pgvector is created by `CREATE EXTENSION IF NOT EXISTS vector`.
- Vector search uses cosine distance: `<=>`.
- Full-text search uses PostgreSQL `ts_rank_cd`, `to_tsvector`, and `plainto_tsquery`.
- Hybrid search combines ranks using:

  `1.0 / (k + vector_rank) + 1.0 / (k + fulltext_rank)`

  The implementation uses `k = 60`.
- Supported filters are currently limited to:
  - Brand: `=` and `!=`
  - Price: `=`, `<`, `<=`, `>`, `>=`
- The repository's default advanced flow uses function calling and a model that supports tool/function calling.

## Deployed Azure resources

The template documentation and Bicep code indicate:

- Azure Container Apps for the web application
- Azure Container Registry
- Azure Database for PostgreSQL Flexible Server
- Azure OpenAI chat and embedding deployments
- User-assigned managed identity
- Application Insights
- Log Analytics
- Optional Azure AI Foundry/AI project resources

Authentication to PostgreSQL and Azure OpenAI is intended to use managed identity/Entra authentication rather than application passwords.

## Infrastructure configuration

The current template provisions PostgreSQL with:

- Major version: `15`
- Tier: `Burstable`
- SKU: `Standard_B1ms`
- Storage: `32 GB`
- High availability: disabled
- Entra-only authentication
- Azure and public-IP firewall options enabled during deployment

Microsoft Learn currently lists PostgreSQL 15 as supported. This does not prove that every subscription or region can provision version 15 at a given moment. Capacity, regional availability, provider registration, and policy may still affect deployment.

## Deployment findings

The observed deployment in `vscode-dev-b64da6-rg` is not complete:

- Container registry succeeded.
- Container Apps environment succeeded.
- Application Insights and Log Analytics succeeded.
- Azure OpenAI succeeded.
- PostgreSQL failed.

The PostgreSQL failure returned:

```text
ParameterOutOfRange
The value of the 'Version' should be in: [].
```

This is evidence of an infrastructure-provider version/capability rejection, not evidence that PostgreSQL 15 is globally retired. The deployment should be repaired or explained before rerunning `azd up`.

## Cost considerations

Costs vary by region and usage. Based on the repository and official service architecture:

- Container Apps bills for consumption/scaling characteristics.
- Azure OpenAI bills by model deployment and token usage.
- PostgreSQL Flexible Server is a continuously billed compute/storage resource in the Burstable configuration.
- Application Insights and Log Analytics bill for telemetry ingestion and retention.

Azure Container Apps can scale to zero for some HTTP applications, but the template's PostgreSQL server, most Azure OpenAI deployments, and monitoring resources may continue to incur charges. Exact costs should be calculated with the Azure Pricing Calculator and the actual subscription region/SKU.

## Official sources

- Repository: https://github.com/Azure-Samples/rag-postgres-openai-python
- Azure Container Apps overview: https://learn.microsoft.com/en-us/azure/container-apps/overview
- Azure Database for PostgreSQL overview: https://learn.microsoft.com/en-us/azure/postgresql/overview
- PostgreSQL supported versions: https://learn.microsoft.com/en-us/azure/postgresql/configure-maintain/concepts-supported-versions
- Azure Developer CLI overview: https://learn.microsoft.com/en-us/azure/developer/azure-developer-cli/overview
- Azure OpenAI model availability: https://learn.microsoft.com/en-us/azure/ai-services/openai/concepts/models
- Azure PostgreSQL pricing: https://azure.microsoft.com/pricing/details/postgresql/flexible-server/
- Azure Container Apps pricing: https://azure.microsoft.com/pricing/details/container-apps/
- Azure OpenAI pricing: https://azure.microsoft.com/pricing/details/cognitive-services/openai-service/

