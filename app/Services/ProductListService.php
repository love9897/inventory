<?php

namespace App\Services;

use App\Models\Product;
use App\Models\User;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\Cache;

class ProductListService
{
    private const CACHE_VERSION_KEY = 'products:list:version';

    public function get(array $filters, User $user): LengthAwarePaginator
    {
        $filters = $this->normalizeFilters($filters);

        return Cache::remember(
            $this->cacheKey($filters, $user),
            now()->addSeconds(300),
            fn () => $this->query($filters, $user)->paginate(15)->withQueryString(),
        );
    }

    public function clearCache(): void
    {
        Cache::add(self::CACHE_VERSION_KEY, 1, now()->addYear());
        Cache::increment(self::CACHE_VERSION_KEY);
    }

    private function query(array $filters, User $user): Builder
    {
        $query = Product::query()->with('category');

        if ($user->role !== 'admin') {
            $query->where('vendor_id', $user->id);
        }

        if ($filters['search'] !== null) {
            $query->where('name', 'like', '%'.$filters['search'].'%');
        }

        if ($filters['category_id'] !== null) {
            $query->where('category_id', $filters['category_id']);
        }

        // Existing category-name filter remains supported.
        if ($filters['category'] !== null) {
            $query->whereHas('category', function (Builder $categoryQuery) use ($filters) {
                $categoryQuery->where('name', 'like', '%'.$filters['category'].'%');
            });
        }

        if ($filters['status'] !== null) {
            $query->where('status', $filters['status']);
        }

        if ($filters['min_price'] !== null) {
            $query->where('price', '>=', $filters['min_price']);
        }

        if ($filters['max_price'] !== null) {
            $query->where('price', '<=', $filters['max_price']);
        }

        return $query->orderBy($filters['sort_by'], $filters['sort_order']);
    }

    private function normalizeFilters(array $filters): array
    {
        return [
            'search' => $filters['search'] ?? null,
            'category' => ($filters['category'] ?? null) ?: null,
            'category_id' => $filters['category_id'] ?? null,
            'status' => $filters['status'] ?? null,
            'min_price' => $filters['min_price'] ?? null,
            'max_price' => $filters['max_price'] ?? null,
            'sort_by' => $filters['sort_by'] ?? 'created_at',
            'sort_order' => $filters['sort_order'] ?? 'desc',
            'page' => (int) ($filters['page'] ?? 1),
        ];
    }

    private function cacheKey(array $filters, User $user): string
    {
        Cache::add(self::CACHE_VERSION_KEY, 1, now()->addYear());
        $version = Cache::get(self::CACHE_VERSION_KEY, 1);

        return 'products:list:v'.$version.':'.sha1(json_encode([
            'filters' => $filters,
            'user_id' => $user->id,
            'role' => $user->role,
        ]));
    }
}
