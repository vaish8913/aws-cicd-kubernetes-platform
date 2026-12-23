```mermaid
flowchart TD
    A["Developer"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI/CD"]

    C --> D["Python Unit Tests"]
    D --> E["Trivy Security Scan"]
    E --> F["Docker Build"]

    C --> G["GitHub OIDC"]
    G --> H["AWS IAM Role"]

    F --> I["Amazon ECR"]
    H --> I

    I --> J["AWS Systems Manager"]
    J --> K["EC2 Ubuntu Instance"]

    K --> L["K3s Kubernetes Cluster"]
    L --> M["Flask Application - 2 Replicas"]

    M --> N["Kubernetes Service"]
    L --> O["Prometheus Monitoring"]

    O --> P["Node Exporter"]
    O --> Q["kube-state-metrics"]
    O --> R["Kubernetes API and cAdvisor"]

    S["Terraform"] --> T["AWS Infrastructure"]
    T --> K

    S --> U["Amazon S3"]
    U --> V["Terraform Remote State"]

    O -. "Future integration" .-> W["Grafana - Planned"]
```