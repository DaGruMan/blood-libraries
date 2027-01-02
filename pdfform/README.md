# pdfform

Reads what somebody filled in on a PDF form: the name and value of each box, the page it is on and where it starts.

```blood
let fields = pdfform.read(bytes)? // the bytes of the file, as [u8]
for f in fields { std.sys.Stdio.write_out("${f.name}: ${f.value}\n")? }
```

- It goes over the boxes on the pages, so it also reads forms whose file leaves out the list of fields, which some programs
  do. They come in the order the file has them, page by page. `left` and `bottom` are in points, for sorting them by place.
- A field inside another has both names, such as `dress.size`. A tick box gives the name of its state: `Off`, `Yes`, `1`.
- `read` fails with `.Locked` for a file with a password, `.TooBig` above 20 MB, 100,000 boxes, 10,000 fields with a name or 2 MB of text, and
  `.Unreadable` for anything else it can't read. It never runs or opens anything in the file.

It reads forms only. A form that was printed to a new PDF has no boxes left and gives an empty list, as does a scan. A list
where several choices are picked gives an empty value.

It uses [Blood's own `pdf` package](https://github.com/anomalyco/blood/tree/v0.0.30/pkg/pdf) to read the file.
