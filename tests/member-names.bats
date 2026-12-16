#!/usr/bin/env bats
# The installed receiver is a prompt. Exercise its shipped constraints and templates.

setup() {
  cd "$BATS_TEST_DIRNAME/.."
}

@test "Ignis may inform Gilgamesh but cannot delegate" {
  [ "$(sed -n '/^performatives_allowed:/,/^artifacts:/s/^  - //p' contracts/ignis-to-gilgamesh.yaml)" = INFORM ]
  jq -e '.properties.schema_version.const == "1" and
    (.properties.suggested_specialist.enum | sort) ==
    (["atlas","locke","ramza","vivi","idg","orran","forge","ignis","vigil","nashu","kupo","orchestrator"] | sort)' schemas/handoff-request.v2.json
  for target in locke ignis nashu orran; do
    grep -Fx "to: $target" "contracts/gilgamesh-to-$target.yaml"
  done
}
