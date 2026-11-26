# Document format

Product documents are plain HTML files in `product/`.
There is no build step.
A person opens them in a browser, an agent reads and edits them directly.
The HTML is the source of truth.

## Skeleton

Every document has this shape.

```html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="doc-id" content="vision">
<meta name="doc-status" content="empty">
<meta name="doc-version" content="0">
<title>Vision and product principles</title>
<link rel="stylesheet" href="assets/docs.css">
</head>
<body>
<nav class="doc-nav"><a href="index.html">All documents</a></nav>
<main>
<article>
  <header>
    <h1>Vision and product principles</h1>
    <p class="lede">One sentence on what this document answers.</p>
  </header>

  <section id="statement" data-status="empty">
    <h2>Vision statement</h2>
    <p class="placeholder">Not written yet.</p>
  </section>

  <section id="open-questions">
    <h2>Open questions</h2>
    <p class="placeholder">None.</p>
  </section>

  <section id="changelog">
    <h2>Changelog</h2>
    <div class="scroll">
      <table>
        <thead><tr><th>Version</th><th>Date</th><th>Drops</th><th>Change</th></tr></thead>
        <tbody></tbody>
      </table>
    </div>
  </section>
</article>
</main>
</body>
</html>
```

Rules:

- Each `meta` tag stands on its own line, exactly in the form shown. Scripts read them with fixed-string matching.
- `doc-id` equals the id in `.agents/pipeline.tsv`.
- Documents in a subdirectory, such as `product/company/`, link `../assets/docs.css` and `../index.html`.
- Content sections carry `id` and `data-status`. The ids come from the recipe and never change.
- `open-questions` and `changelog` are bookkeeping sections. They carry no `data-status`.
- Use semantic elements only: `h3`, `p`, `ul`, `ol`, `dl`, `table`, `figure`, `blockquote`. Wrap every table in `<div class="scroll">`.
- No inline styles and no scripts. A document must be fully readable with JavaScript off.
- Visible text follows the `language:` in `PRODUCT.md`. Ids, attributes and class names stay English.

## Statuses

Section status, in `data-status`:

| Value | Meaning |
|---|---|
| `empty` | Nothing confirmed. Holds only the placeholder. |
| `draft` | Has content, and also a gap or a pending assumption. |
| `complete` | Meets the recipe's "done when" and holds no pending assumption. |

An optional section the user decided to skip holds one paragraph with the decision and its reason, and is `complete`.

Document status, in the `doc-status` meta:

| Value | Rule |
|---|---|
| `empty` | Every content section is `empty`. |
| `draft` | Anything in between. |
| `complete` | Every content section is `complete`. |

## Claim labels

Every element that states something about the product carries two attributes.

```html
<p data-kind="fact" data-src="vision#D3">Owners of small rental flats lose track of deposits.</p>
<li data-kind="assumption" data-src="vision#B1.2">They manage two to five flats.</li>
<tr data-kind="hypothesis" data-src="personas#D7"><td>...</td></tr>
```

- `data-kind` is `fact`, `assumption` or `hypothesis`.
- `data-src` is `<session id>#D<n>` for a drop, or `<session id>#B<n>.<item>` for a batch item.
- For research the source is `research` and the element contains a link to the source.
- Put the attributes on the smallest block element that holds the claim: `p`, `li`, `dd`, `tr` or `blockquote`.
- Quote the user's key wording in a `blockquote` where the exact words matter.
- Headings, table headers and connecting prose carry no label.

The stylesheet marks assumptions and hypotheses visibly.
Facts are unmarked.

## The writer step

Run it after about three drops, after every batch, and whenever a section can be closed.

1. Read the journal and the document. Find drops and batch results the changelog does not cover yet.
2. Merge each new item into its section. Keep facts and numbers exact. Replace the placeholder when the first content arrives.
3. Apply batch results: confirmed and corrected assumptions become facts, rejected ones are removed.
4. Set each touched section's `data-status` from the recipe's "done when".
5. Set the `doc-status` meta from the section statuses.
6. Increase `doc-version` by one.
7. Add a changelog row: version, date, drops covered, one sentence on what changed.
8. Update the document's row in `product/index.html`: both `data-status` attributes and the visible label.
9. Update the digests that mirror this document. `VISION.md` mirrors `vision`. `PRODUCT.md` holds the brief and the key facts of every stage.
   The first line under the digest title is `source: product/<file> v<doc-version>`, followed by `status: <doc-status>`.
10. Update the journal header: `drops`, `pending_assumptions`, `updated`.
11. Run `make docs-check` and fix what it reports.

Never rewrite a document from scratch.
Never remove earlier information.
When a decision changes, write the new version and note the change in the changelog.
