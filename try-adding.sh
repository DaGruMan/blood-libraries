#!/bin/sh
# Adds each library to an empty project, from the last commit here, and uses it once.
set -e
# atlas brings folk from the same place, and srd and ogl bring tabletop, which Blood only allows for a local one if asked.
export BLOOD_PKG_ALLOW_LOCAL=1
here=$(cd "$(dirname "$0")" && pwd)
rev=$(git -C "$here" rev-parse HEAD)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
try() {
    blood new "$work/$1" --name app --lib > /dev/null
    (
        cd "$work/$1"
        blood pkg add "file://$here" --rev "$rev" --path "$1" --name "$1"
        printf 'namespace app\n\ntest "it can be used" {\n    %s\n}\n' "$2" > used_tests.blood
        blood test used_tests.blood
    )
}
try mentions 'assert mentions.unknown("Lady Corwen Ash arrived.", ["Mara"], 8) == ["Lady Corwen Ash"]'
try recall 'assert recall.search([recall.Doc { text: "We sold the van." }], recall.read("which vehicle?", recall.Words.english()), 3).len() == 1'
try drafts 'assert !drafts.Queue.new().unsaved()'
try rolls 'assert rolls.parse_dice("4d6kh3")?.range() == (3, 18)'
try folk 'assert folk.roles("crime").len() == 12'
try atlas 'assert atlas.draw("town", 42).to_svg("x").starts_with("<svg")'
try tabletop 'assert tabletop.budget([3, 3, 3, 4], .Moderate) == 1050'
try srd 'assert srd.names().len() == 330 && srd.creature("Lich") is .Some(_)'
try ogl 'assert ogl.names().len() == 297 && ogl.creature("Divi") is .Some(_)'
try pdfform 'assert (pdfform.read(std.bytes.of_str("no PDF").view_of()) catch { pdfform.Trouble.Unreadable => [], _ => [pdfform.Field { name: "", value: "", page: 0, left: 0.0, bottom: 0.0 }] }).is_empty()'
echo "Every library can be added and used."
