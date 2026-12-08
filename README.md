Vault ACL Least Privilege Assessment



1\. Objective

Verify that a restricted deployment-job token can read only the secret required by the job and is denied unauthorized operations.



2\. Environment

\- HashiCorp Vault

\- PowerShell

\- Vault CLI

\- KV Version 2

\- Local Vault development server



3\. Corrected ACL Policy



File: `demo-a-reader.hcl`



```hcl

path "secret/data/demo-a" {

&#x20; capabilities = \["read"]

}

```



KV v2 uses `secret/data/` as its underlying data API path. The policy grants only read access to the exact `demo-a` secret.



4\. Verification Procedure



Set the Vault address and restricted token:



```powershell

$env:VAULT\_ADDR = "http://127.0.0.1:8200"

$env:VAULT\_TOKEN = "<RESTRICTED\_TOKEN>"

```



Run the permission-check script:



```powershell

.\\verify-permissions.ps1

```



Use the restricted deployment-job token, not the administrator token.

5\. Test Results



| Operation | Expected | Observed |

|---|---|---|

| Read demo-a | Allow | Allowed |

| Read demo-b | Deny | HTTP 403 |

| Write demo-a | Deny | HTTP 403 |

| Create demo-b | Deny | HTTP 403 |

| Write ACL policy | Deny | HTTP 403 |

| List ACL policies | Deny | HTTP 403 |



6\. Troubleshooting and Reasoning



The original broad policy used:



hcl

path "secret/data/\*" {

&#x20; capabilities = \["read"]

}





This allowed reading every secret under the KV v2 data path.



The corrected policy restricts access to one exact secret path and grants only the required `read` capability.



7\. Limitations



Testing was performed using Vault's disposable development server. Its in-memory data is temporary and the environment is not suitable for production use.



8\. Safety



\- Dummy secret values were used for testing.

\- The restricted token was used for permission verification.

\- Vault tokens and administrator credentials must never be committed to GitHub.



9\. Conclusion



The restricted token successfully reads `secret/demo-a` and receives permission-denied responses for the tested unauthorized operations. This demonstrates the principle of least privilege for the tested deployment-job requirements.

