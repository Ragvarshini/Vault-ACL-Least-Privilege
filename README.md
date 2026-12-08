\# Vault ACL Least Privilege Assessment



\## Objective

To verify that a restricted Vault token has only the minimum permissions required.



\## Tools Used

\- HashiCorp Vault

\- PowerShell

\- HCL



\## ACL Policy



path "secret/data/demo-a" {

&#x20; capabilities = \["read"]

}



\## Test Results



| Test | Expected Result |

|---|---|

| Read demo-a | Allowed |

| Read demo-b | Denied |

| Create demo-a | Denied |

| Create demo-b | Denied |

| Update demo-a | Denied |

| Create ACL policy | Denied |

| Policy administration | Denied |



\## Conclusion

The restricted token can read only demo-a.

Other secret access and policy administration operations are denied.

This demonstrates the principle of least privilege.

