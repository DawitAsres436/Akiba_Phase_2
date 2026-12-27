
from documents.models import Document, Category, Tag
from django.db.models import Q, F, Count, Avg, Sum


# 1. Retrieve all documents
all_documents = Document.objects.all()
print("All documents:", all_documents.count())


# 2. Retrieve published documents
published = Document.objects.filter(is_published=True)
print("Published documents:", published.count())


# 3. Retrieve unpublished documents
unpublished = Document.objects.filter(is_published=False)
print("Unpublished documents:", unpublished.count())


# 4. Search documents containing Django in the title
django_documents = Document.objects.filter(title__icontains="Django")
print("Titles containing Django:", django_documents.count())


# 5. Retrieve the latest 10 documents
latest_documents = Document.objects.order_by("-created_at")[:10]
print("Latest 10 documents:", latest_documents.count())


# 6. Documents with more than 100 views
popular_documents = Document.objects.filter(views__gt=100)
print("Documents with more than 100 views:", popular_documents.count())


# 7. Documents belonging to Programming category
programming_documents = Document.objects.filter(
    category__name="Programming"
)
print("Programming documents:", programming_documents.count())


# 8. Documents with zero views
zero_view_documents = Document.objects.filter(views=0)
print("Documents with zero views:", zero_view_documents.count())


# 9. Count published documents
published_count = Document.objects.filter(is_published=True).count()
print("Published count:", published_count)


# 10. Categories having more than 5 documents
categories = Category.objects.annotate(
    document_count=Count("documents")
).filter(document_count__gt=5)

print("Categories with more than 5 documents:")

for category in categories:
    print(category.name, category.document_count)

# Search documents where title OR body contains Django
search_results = Document.objects.filter(
    Q(title__icontains="Django") |
    Q(body__icontains="Django")
)

print("Q object search results:", search_results.count())



# 12. F expressions - Increase views safely
Document.objects.update(views=F("views") + 1)

print("Views increased by 1 for all documents.")


# 13. Aggregate - Calculate overall statistics
statistics = Document.objects.aggregate(
    total_documents=Count("id"),
    average_views=Avg("views"),
    total_views=Sum("views")
)

print("Document statistics:", statistics)


# 14. Annotate - Count documents in each category
category_statistics = Category.objects.annotate(
    total_documents=Count("documents")
)

print("Documents in each category:")

for category in category_statistics:
    print(category.name, category.total_documents)
