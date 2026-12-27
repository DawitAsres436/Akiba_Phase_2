
from documents.models import Document
from django.db import connection, reset_queries
from django.conf import settings


# Enable query logging for this demonstration
settings.DEBUG = True


# 1. WITHOUT OPTIMIZATION
reset_queries()

documents = Document.objects.all()[:100]

for document in documents:
    print(
        document.title,
        document.author.username,
        document.category.name if document.category else "No category"
    )

print("Queries without optimization:", len(connection.queries))


# 2. WITH select_related()
reset_queries()

documents = Document.objects.select_related(
    "author",
    "category"
)[:100]

for document in documents:
    print(
        document.title,
        document.author.username,
        document.category.name if document.category else "No category"
    )

print("Queries with select_related:", len(connection.queries))


# 3. WITH prefetch_related()
reset_queries()

documents = Document.objects.prefetch_related(
    "tags"
)[:100]

for document in documents:
    print(document.title)

    for tag in document.tags.all():
        print("Tag:", tag.name)

print("Queries with prefetch_related:", len(connection.queries))


# 4. COMBINED OPTIMIZATION
reset_queries()

documents = Document.objects.select_related(
    "author",
    "category"
).prefetch_related(
    "tags"
)[:100]

for document in documents:
    print(document.title, document.author.username)

    for tag in document.tags.all():
        print("Tag:", tag.name)

print("Queries with combined optimization:", len(connection.queries))
