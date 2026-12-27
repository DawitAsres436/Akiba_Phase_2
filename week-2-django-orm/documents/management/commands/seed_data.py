
from django.core.management.base import BaseCommand
from django.contrib.auth import get_user_model
from django.utils.text import slugify
from documents.models import Category, Tag, Document
import random


class Command(BaseCommand):
    help = "Generate sample categories, tags, authors, and documents"

    def handle(self, *args, **kwargs):

        # 1. Create categories
        category_names = [
            "Programming",
            "Database",
            "Cybersecurity",
            "Networking",
            "Web Development",
        ]

        categories = []

        for name in category_names:
            category, created = Category.objects.get_or_create(
                name=name,
                defaults={"description": f"Articles about {name}"}
            )
            categories.append(category)

        self.stdout.write(self.style.SUCCESS("Categories created."))

        # 2. Create tags
        tag_names = [
            "Python", "Django", "SQL", "PostgreSQL", "Security",
            "Linux", "API", "Backend", "JavaScript", "Networking",
        ]

        tags = []

        for name in tag_names:
            tag, created = Tag.objects.get_or_create(name=name)
            tags.append(tag)

        self.stdout.write(self.style.SUCCESS("Tags created."))

        # 3. Create authors
        User = get_user_model()
        authors = []

        for number in range(1, 6):
            username = f"author{number}"

            user, created = User.objects.get_or_create(
                username=username,
                defaults={
                    "email": f"author{number}@example.com"
                }
            )
            authors.append(user)

        self.stdout.write(self.style.SUCCESS("Authors created."))

        # 4. Create 1000 documents
        titles = [
            "Introduction to Python",
            "Understanding Django Models",
            "PostgreSQL Database Basics",
            "Introduction to Cybersecurity",
            "Understanding REST APIs",
            "Linux Command Line Guide",
            "Web Development Fundamentals",
            "Database Relationships Explained",
            "Network Security Fundamentals",
            "Backend Development Guide",
        ]

        documents = []

        for number in range(1, 1001):
            title = f"{random.choice(titles)} - Article {number}"
            slug = slugify(title)

            document = Document(
                title=title,
                slug=slug,
                body=f"This is sample article number {number}. "
                     f"It explains important concepts in backend development.",
                author=random.choice(authors),
                category=random.choice(categories),
                is_published=random.choice([True, False]),
                views=random.randint(0, 500),
            )

            documents.append(document)

        Document.objects.bulk_create(documents, batch_size=200)

        self.stdout.write(self.style.SUCCESS("1000 documents created."))

        # 5. Assign random tags to documents
        created_documents = Document.objects.order_by("-id")[:1000]

        for document in created_documents:
            document.tags.set(random.sample(tags, k=random.randint(1, 4)))

        self.stdout.write(
            self.style.SUCCESS("Tags assigned to documents.")
        )

        self.stdout.write(
            self.style.SUCCESS("Sample database seeding completed!")
        )
