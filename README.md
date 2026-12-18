# elekto.meta.test
Repository for test metadata for Elekto

| Elections | What they are |
|---|---|
| `name_the_app`, `2021/` | Sample elections |
| `steering/` | Real Kubernetes Steering elections, copied from [kubernetes/community](https://github.com/kubernetes/community/tree/main/elections/steering) (Apache-2.0) |
| `edge/` | Hand-written elections with unusual logins and text in several languages |

Elekto's own tests use a copy of this repository, `test/meta.zip` in [elekto-dev/elekto](https://github.com/elekto-dev/elekto). A change here reaches them when that file is updated.

## Updating the Steering elections

```sh
scripts/update-steering.sh <full commit SHA of kubernetes/community>
```

The commit in use is recorded in `elections/steering/SOURCE`. Do not edit the copied files by hand.
