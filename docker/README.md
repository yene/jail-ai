# docker SBX

sbx is opinionated and allows you to inject secrets into HTTP requests.


# use orbstack
don't use Docker desktop

```bash
alias ubuntu="docker run -it --rm -v $(pwd):/mnt/host -w /mnt/host --name debug-ubuntu ubuntu"
alias debian="docker run -it --rm -v $(pwd):/mnt/host -w /mnt/host --name debug-debian debian"

```
