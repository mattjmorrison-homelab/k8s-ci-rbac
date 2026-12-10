#!/usr/bin/env bats

setup() {
  cd "$BATS_TEST_DIRNAME/.."
  RENDERED="$(helm template traefik-ci-test .)"
  export RENDERED
}

@test "traefik-ci-writer Role grants access to traefik.io ingressroutes" {
  resources=$(echo "$RENDERED" | yq eval-all '
    select(.kind == "Role" and .metadata.name == "traefik-ci-writer") |
    .rules[] | select(.apiGroups[0] == "traefik.io") | .resources[0]
  ' -)
  [ "$resources" = "ingressroutes" ]
}
