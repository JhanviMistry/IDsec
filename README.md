# IDsec
# Enterprise Endpoint & Identity Security Sandbox (Zero-Touch & Zero-Trust)

An interactive Zero-Trust device and identity verification proof-of-concept (POC) for **macOS** and **iOS** enterprise environments, built with **Python**, **OIDC / SAML 2.0**, **MDM posture simulation**, and **Terraform**.

---

## Architecture Overview

```text
[Endpoint / Device Posture] ---> [MDM Telemetry (macOS / iOS)] ---+
                                                                  |
                                                                  v
[User / Recruiter] ---> [Auth0 IdP (OIDC & SAML 2.0)] ---> [Policy Decision Point] ---> [Access Granted / Denied (403)]
                                                                  ^
                                                                  |
                                                      [Terraform IaC (Auth0)]
```

### What This POC Demonstrates
1. **Identity Provider (Auth0)**: Configures OIDC and SAML 2.0 authentication flows and injects custom identity claims (`role`, `department`, `mfa_verified`) via a Post-Login Action.
2. **Infrastructure as Code (Terraform)**: Provisions and tracks Auth0 applications, Post-Login Actions, trigger bindings, and demo identities declaratively.
3. **Device Posture & Conditional Access (Planned / In Progress)**: Evaluates macOS and iOS posture attributes (MDM enrollment, FileVault/passcode, OS version, jailbreak/SIP status) alongside identity claims before granting access.

---

## Repository Structure

```text
.
├── README.md
├── .gitignore
└── terraform/
    ├── providers.tf          # Terraform & auth0 provider configuration
    ├── variables.tf          # Input variables for Auth0 tenant, M2M credentials, and URLs
    ├── main.tf               # Auth0 OIDC/SAML clients, Post-Login Action, trigger, and demo user
    ├── outputs.tf            # Exported client IDs, secrets, and SAML SSO URL
    └── actions/
        └── inject_zt_claims.js
```

---

## Prerequisites

* **Auth0 Free Developer Account** with a tenant created (for example, `zt-sandbox-demo.us.auth0.com`).
* **Auth0 Machine-to-Machine (M2M) Application** authorized for the **Auth0 Management API** with scopes to manage clients, actions, triggers, and users.
* **Terraform** (`>= 1.6.0`) installed locally.

---

## Setup & Deployment

### 1. Configure Auth0 Tenant (Step 1)
1. Create a free Auth0 tenant and note your **Domain**.
2. Create a **Regular Web Application** for **OIDC** and configure allowed callback and logout URLs (`http://localhost:8000/auth/oidc/callback` and your deployed URL).
3. Create a **Regular Web Application** for **SAML 2.0**, enable the **SAML2 Web App** addon, set the Assertion Consumer Service (ACS) URL (`http://localhost:8000/auth/saml/acs`), and download the Auth0 signing certificate (`.pem`).
4. Create a demo user (`demo.engineer@zerotrust-sandbox.local`) with custom `app_metadata` (`role`, `department`, `mfa_verified`) and deploy the Post-Login Action so custom claims appear in tokens and SAML assertions.
5. Create a **Machine-to-Machine (M2M)** application authorized for the Auth0 Management API to run Terraform.

### 2. Provision Auth0 Resources with Terraform (Step 2)
Set your Terraform variables via environment variables rather than hardcoding secrets:

```bash
cd terraform

export TF_VAR_auth0_domain="YOUR_AUTH0_DOMAIN"
export TF_VAR_auth0_client_id="YOUR_M2M_CLIENT_ID"
export TF_VAR_auth0_client_secret="YOUR_M2M_CLIENT_SECRET"
export TF_VAR_demo_user_password="ChangeMe!StrongPass123"

terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

View generated outputs:

```bash
terraform output
terraform output -raw oidc_client_secret
```

---

## Security & Git Hygiene

Never commit secrets, credentials, or Terraform state files to version control. Ensure your `.gitignore` includes:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
tfplan
*.tfvars
.env
```

---

## Roadmap

* [x] **Step 1**: Auth0 tenant setup for OIDC, SAML 2.0, custom claims, and demo user
* [x] **Step 2**: Terraform provider and variable setup (plus core Auth0 IaC resources)
* [ ] **Step 3**: FastAPI backend, macOS/iOS MDM posture simulator, OIDC/SAML token verification, and conditional access policy engine
* [ ] **Step 4**: Interactive CLI demo script, executive architecture deck, and free cloud deployment