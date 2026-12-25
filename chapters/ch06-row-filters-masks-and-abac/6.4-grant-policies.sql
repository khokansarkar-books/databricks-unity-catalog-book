-- Mastering Databricks Unity Catalog | Chapter 6: Fine-Grained Security and Attribute-Based Access Control | 6.4 Attribute-Based Access Control (ABAC) | GRANT Policies

CREATE POLICY grant_approved_mcp_services
ON SCHEMA retail_prod.ai_tools
COMMENT 'Approved MCP services for support engineers'
TO `support-engineers`
EXCEPT `contractors`
GRANT EXECUTE FOR MCP SERVICES
WHEN has_tag_value('access_status', 'approved');

SHOW EFFECTIVE POLICIES ON SCHEMA retail_prod.ai_tools;
