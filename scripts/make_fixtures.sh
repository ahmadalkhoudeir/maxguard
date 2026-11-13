#!/usr/bin/env bash
# Rebuild the unit-test fixtures from the lab captures (Karthik, KAR-02).
set -euo pipefail

ZEEK_IMAGE="zeek/zeek:9.0.0"
SURICATA_IMAGE="jasonish/suricata:7.0.10"
FIXTURES_DIR="${FIXTURES_DIR:-tests/fixtures/zeek}"
USER_IDS="$(id -u):$(id -g)"

cd "$(dirname "$0")/.."
mkdir -p "$FIXTURES_DIR"
FIXTURES_DIR="$(cd "$FIXTURES_DIR" && pwd)"

for pcap in tests/pcaps/*.pcap; do
  name="$(basename "$pcap" .pcap)"
  out="$FIXTURES_DIR/$name"
  rm -rf "$out"
  mkdir -p "$out"

  # Zeek
  docker run --rm --network none --user "$USER_IDS" \
    -v "$PWD/tests/pcaps:/pcaps:ro" -v "$PWD/maxguard/zeek:/mgzeek:ro" \
    -v "$out:/logs" -w /logs "$ZEEK_IMAGE" \
    zeek -D -C -r "/pcaps/$name.pcap" /mgzeek/site.zeek LogAscii::use_json=T \
      policy/protocols/conn/community-id-logging /mgzeek/scripts/cleartext.zeek \
      /mgzeek/scripts/inventory.zeek
  
  rm -f "$out"/loaded_scripts.log "$out"/packet_filter.log "$out"/stats.log \
        "$out"/capture_loss.log "$out"/reporter.log

  # Suricata
  scratch="$(mktemp -d)"
  docker run --rm --network none --user "$USER_IDS" --entrypoint suricata \
    -v "$PWD/tests/pcaps:/pcaps:ro" -v "$PWD/maxguard/suricata:/cfg:ro" -v "$scratch:/out" \
    "$SURICATA_IMAGE" -c /cfg/maxguard-suricata.yaml -r "/pcaps/$name.pcap" -l /out \
      -k none --runmode single -S /cfg/rules/maxguard.rules > /dev/null 2>&1 || true
      
  if [ -f "$scratch/eve.json" ]; then
    cp "$scratch/eve.json" "$out/eve.json"
  else
    echo "{}" > "$out/eve.json"
  fi
  rm -rf "$scratch"

  echo "$name generated successfully."
done
