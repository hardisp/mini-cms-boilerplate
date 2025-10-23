# Laravel + Filament + Lighthouse CMS Boilerplate

This guide outlines the architecture, data model, and implementation plan for building a Laravel-based CMS with Filament for admin management and Lighthouse for GraphQL API exposure.

## 1. Core Packages to Install

Install these composer packages:

- **Filament (admin UI / CMS)**: `filament/filament`
- **Lighthouse (GraphQL)**: `nuwave/lighthouse`
- **Spatie Media Library**: `spatie/laravel-medialibrary`
- **Spatie Tags**: `spatie/laravel-tags`
- **Optional SEO Helper**: `romanzipp/laravel-seo`

These are the load-bearing packages for your CMS.

---

## 2. High-Level Architecture

- Laravel app running Filament (admin) + Lighthouse (GraphQL).
- Storage: local / S3 via Laravel filesystem (Spatie MediaLibrary).
- Database: Eloquent models for `Post`, `Page`, `Category`, `Menu`, `MenuItem`, `SeoMeta`, plus Spatie tags.
- Filament provides admin UI for pages/posts/menus using `RichEditor` and `FileUpload`.
- Lighthouse provides GraphQL queries and mutations.

---

## 3. Data Model Summary

- `Post` → belongsTo `Category`, has media, tags, and SEO metadata.
- `Page` → can be nested, has media and SEO.
- `Menu` → hasMany `MenuItem`.
- `SeoMeta` → polymorphic (for posts/pages/categories).
- `Meta` → polymorphic key-value metadata.

---

## 4. Example Migrations & Models

### Migration: posts

```php
Schema::create('posts', function (Blueprint $table){
    $table->id();
    $table->string('title');
    $table->string('slug')->unique();
    $table->foreignId('category_id')->nullable()->constrained()->nullOnDelete();
    $table->text('excerpt')->nullable();
    $table->longText('content')->nullable();
    $table->boolean('is_published')->default(false);
    $table->timestamp('published_at')->nullable();
    $table->json('extra')->nullable();
    $table->timestamps();
});
```

### Model: Post

```php
class Post extends Model implements HasMedia {
    use InteractsWithMedia, HasTags;
    protected $casts = ['extra' => 'array', 'published_at' => 'datetime'];
    public function category(){ return $this->belongsTo(Category::class); }
    public function seo(){ return $this->morphOne(SeoMeta::class, 'model'); }
}
```

---

## 5. Filament Resource Form Example

```php
TextInput::make('title')->required(),
RichEditor::make('content')->toolbar(['bold','italic','link']),
FileUpload::make('hero_image')->image()->directory('posts'),
TagsInput::make('tags')->label('Tags'),
TextInput::make('seo_title')->label('SEO Title'),
TextInput::make('seo_description')->label('SEO Description'),
```

---

## 6. GraphQL Schema Example

```graphql
type Post {
  id: ID!
  title: String!
  slug: String!
  excerpt: String
  content: String
  tags: [String!]!
  category: Category
  seo: SeoMeta
  publishedAt: DateTime
}

type Query {
  posts(first: Int = 10): [Post!]!
  post(slug: String!): Post
}
```

---

## 7. Example TypeScript Client

```ts
import { GraphQLClient, gql } from 'graphql-request';

const client = new GraphQLClient('https://cms.example.com/graphql');

export async function fetchPost(slug: string) {
  const query = gql`
    query ($slug: String!) {
      post(slug: $slug) {
        id title slug excerpt content
        seo { title description }
      }
    }
  `;
  return client.request(query, { slug });
}
```

---

## 8. Next Steps

1. Build Eloquent models & migrations.
2. Create Filament resources for Posts, Pages, Categories, Menus.
3. Configure Lighthouse schema & resolvers.
4. Add authentication and GraphQL access control.
5. Build frontend that consumes GraphQL API.
