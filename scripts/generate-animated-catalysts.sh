#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
wiki_dir="$(cd -- "${script_dir}/.." && pwd)"

source_dir="${1:-${wiki_dir}/imgs/wands/catalysts}"
output_file="${2:-${wiki_dir}/imgs/wands/catalysts/animated_catalysts.gif}"
frame_delay="${FRAME_DELAY:-70}"

if ! command -v magick >/dev/null 2>&1; then
  echo "magick (ImageMagick) is required to generate the animated catalysts GIF." >&2
  exit 1
fi

frames=()
while IFS= read -r frame; do
  case "$(basename "${frame}")" in
    animated_catalysts.gif) ;;
    *)
      frames+=("${frame}")
      ;;
  esac
done < <(find "${source_dir}" -maxdepth 1 -type f -name '*_catalyst.png' | sort)

if [ "${#frames[@]}" -eq 0 ]; then
  echo "No catalyst textures were found in ${source_dir}." >&2
  exit 1
fi

mkdir -p "$(dirname -- "${output_file}")"

magick "${frames[@]}" \
  -set delay "${frame_delay}" \
  -loop 0 \
  -layers Optimize \
  "${output_file}"

echo "Generated ${output_file} from ${#frames[@]} catalyst textures."
