# Execution of TF

To make use of a Terraform build with an environment file, you need to supply an env file command:

```bash

export $(cat env.local | xargs)

```
