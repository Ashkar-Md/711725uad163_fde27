# Answers from your own documents

## The rules of the house

Students ask Meera the same questions every day. "When does the gate close?" "Who pays for a broken window?" All answers are in a rule book with 40 pages.

A language model has never read this book. If you ask it, it invents a likely closing time.

:::interactive{type="picture" id="open-book"}
:::

You saw the idea of today: do not ask the model what it knows. Give it the right page, and let it answer from this page. This is called **retrieval-augmented generation**, or **RAG**. Retrieval means finding.

## Four steps

:::interactive{type="scene" id="rag-way"}
:::

Most mistakes happen in the search and not in the model. If the right passage does not arrive, even the best model cannot answer.

## Cut the book into passages

You cannot send 40 pages with each question. So you cut the text into passages, often called **chunks**. A chunk should hold one complete thought.

If the chunks are too small, the answer is cut in half. If they are too large, much useless text comes with them. The best places to cut are headings and paragraphs. Keep the name of the document and the heading with each chunk, because you need them as the source.

:::interactive{type="lab" id="chunk-size"}
:::

## How well does a passage fit?

The simplest score counts the common words. But "the" and "is" are in every passage, so rare words must count more. "Gate" says more than "the".

```python trace
question = {"when", "gate", "close"}
passages = {"A": {"the", "gate", "close", "22"}, "B": {"window", "close"}}
best = None
for name, words in passages.items():
    score = len(question & words)
    print(name, score)
    if best is None or score > best[1]:
        best = (name, score)
print(best[0])
```

The sign `&` gives the words that are in both sets.

## Search by meaning

A student asks: "When must I be back at night?" The book says "The gate closes at 22:00". There is no common word, so the word search finds nothing.

An **embedding** turns a text into a long list of numbers. Texts with a similar meaning get similar numbers, so they point in the same direction.

:::interactive{type="picture" id="arrows"}
:::

The number for "same direction" is the **cosine similarity**. It is 1 for the same direction and 0 for no relation. Good systems use both ways: the search by meaning and the search by words, which is better for names and numbers.

## No source, no answer

The prompt gets the question and the best passages, each with a number. The rules are strict: answer only from these passages, name the number of the source, and say "I did not find this" when the answer is not there.

:::interactive{type="compare" id="with-source"}
:::

A source also helps the reader, because the reader can check it. And do not forget the permissions: a student must never get an answer from a document that this student may not read. So filter the documents **before** the search.

## What you know now

- RAG finds passages first, and lets the model answer only from them.
- Good chunks hold one complete thought and know their source.
- When nothing fits, the right answer is "I did not find this".

:::interactive{type="sort" id="search-or-model"}
:::
