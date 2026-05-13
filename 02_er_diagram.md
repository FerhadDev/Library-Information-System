# Practice 2 — ER Diagram: Library Information System

## How to create the diagram in draw.io

1. Go to https://www.diagrams.net/
2. Create a new diagram
3. Use **Entity** shapes (Extras → Edit Diagram) or paste the XML below

---

## Entities & Attributes

### `genre`
- **id** (PK)
- name

### `author`
- **id** (PK)
- full_name
- birth_year

### `book`
- **id** (PK)
- title
- pub_year
- isbn
- *author_id* (FK → author)
- *genre_id* (FK → genre)

### `book_copy`
- **id** (PK)
- status
- *book_id* (FK → book)

### `reader`
- **id** (PK)
- full_name
- email
- date_of_birth
- is_active

### `loan`
- **id** (PK)
- issued_at
- due_date
- returned_at
- status
- *reader_id* (FK → reader)
- *book_copy_id* (FK → book_copy)

---

## Relationships & Cardinalities

```
author   1 ──────────── N   book
genre    1 ──────────── N   book
book     1 ──────────── N   book_copy
reader   1 ──────────── N   loan
book_copy 1 ──────────── N   loan
```

> `loan` acts as the bridge (junction) between `reader` and `book_copy`,
> representing the M:N relationship between readers and books through physical copies.

---

## draw.io XML (paste into Extras → Edit Diagram)

```xml
<mxGraphModel>
  <root>
    <mxCell id="0"/>
    <mxCell id="1" parent="0"/>

    <!-- GENRE -->
    <mxCell id="2" value="genre" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="20" y="20" width="160" height="90" as="geometry"/>
    </mxCell>
    <mxCell id="3" value="PK id" style="shape=tableRow;" vertex="1" parent="2"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="4" value="name" style="shape=tableRow;" vertex="1" parent="2"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>

    <!-- AUTHOR -->
    <mxCell id="10" value="author" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="20" y="180" width="160" height="120" as="geometry"/>
    </mxCell>
    <mxCell id="11" value="PK id" style="shape=tableRow;" vertex="1" parent="10"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="12" value="full_name" style="shape=tableRow;" vertex="1" parent="10"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="13" value="birth_year" style="shape=tableRow;" vertex="1" parent="10"><mxGeometry y="90" width="160" height="30" as="geometry"/></mxCell>

    <!-- BOOK -->
    <mxCell id="20" value="book" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="240" y="100" width="160" height="180" as="geometry"/>
    </mxCell>
    <mxCell id="21" value="PK id" style="shape=tableRow;" vertex="1" parent="20"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="22" value="title" style="shape=tableRow;" vertex="1" parent="20"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="23" value="pub_year" style="shape=tableRow;" vertex="1" parent="20"><mxGeometry y="90" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="24" value="isbn" style="shape=tableRow;" vertex="1" parent="20"><mxGeometry y="120" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="25" value="FK author_id" style="shape=tableRow;" vertex="1" parent="20"><mxGeometry y="150" width="160" height="30" as="geometry"/></mxCell>

    <!-- BOOK_COPY -->
    <mxCell id="30" value="book_copy" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="460" y="100" width="160" height="120" as="geometry"/>
    </mxCell>
    <mxCell id="31" value="PK id" style="shape=tableRow;" vertex="1" parent="30"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="32" value="status" style="shape=tableRow;" vertex="1" parent="30"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="33" value="FK book_id" style="shape=tableRow;" vertex="1" parent="30"><mxGeometry y="90" width="160" height="30" as="geometry"/></mxCell>

    <!-- READER -->
    <mxCell id="40" value="reader" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="680" y="20" width="160" height="180" as="geometry"/>
    </mxCell>
    <mxCell id="41" value="PK id" style="shape=tableRow;" vertex="1" parent="40"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="42" value="full_name" style="shape=tableRow;" vertex="1" parent="40"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="43" value="email" style="shape=tableRow;" vertex="1" parent="40"><mxGeometry y="90" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="44" value="date_of_birth" style="shape=tableRow;" vertex="1" parent="40"><mxGeometry y="120" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="45" value="is_active" style="shape=tableRow;" vertex="1" parent="40"><mxGeometry y="150" width="160" height="30" as="geometry"/></mxCell>

    <!-- LOAN -->
    <mxCell id="50" value="loan" style="shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;" vertex="1" parent="1">
      <mxGeometry x="460" y="300" width="160" height="210" as="geometry"/>
    </mxCell>
    <mxCell id="51" value="PK id" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="30" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="52" value="issued_at" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="60" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="53" value="due_date" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="90" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="54" value="returned_at" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="120" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="55" value="status" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="150" width="160" height="30" as="geometry"/></mxCell>
    <mxCell id="56" value="FK reader_id" style="shape=tableRow;" vertex="1" parent="50"><mxGeometry y="180" width="160" height="30" as="geometry"/></mxCell>

    <!-- RELATIONSHIPS -->
    <!-- author 1:N book -->
    <mxCell id="60" edge="1" source="11" target="25" parent="1">
      <mxGeometry relative="1" as="geometry"/>
    </mxCell>
    <!-- genre 1:N book -->
    <mxCell id="61" edge="1" source="3" target="25" parent="1">
      <mxGeometry relative="1" as="geometry"/>
    </mxCell>
    <!-- book 1:N book_copy -->
    <mxCell id="62" edge="1" source="21" target="33" parent="1">
      <mxGeometry relative="1" as="geometry"/>
    </mxCell>
    <!-- book_copy 1:N loan -->
    <mxCell id="63" edge="1" source="31" target="56" parent="1">
      <mxGeometry relative="1" as="geometry"/>
    </mxCell>
    <!-- reader 1:N loan -->
    <mxCell id="64" edge="1" source="41" target="56" parent="1">
      <mxGeometry relative="1" as="geometry"/>
    </mxCell>
  </root>
</mxGraphModel>
```

---


