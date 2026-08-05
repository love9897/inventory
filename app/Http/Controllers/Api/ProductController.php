<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\ProductResource;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{
    // Search, filter and paginate products
    public function index(Request $request)
    {
        Gate::authorize('viewAny', Product::class);

        $filters = $request->validate([
            'search' => 'nullable|string|max:255',
            'category' => 'nullable|string|max:255',
            'status' => 'nullable|in:active,inactive',
            'min_price' => 'nullable|numeric|min:0',
            'max_price' => 'nullable|numeric|min:0|gte:min_price',
            'sort_by' => 'nullable|in:name,price,stock,created_at',
            'sort_order' => 'nullable|in:asc,desc',
            'page' => 'nullable|integer|min:1',
        ]);

        $user = $request->user();
        $query = Product::query()->with('category');

        // Admin can see all products. Vendor can see only their own products.
        if ($user->role !== 'admin') {
            $query->where('vendor_id', $user->id);
        }

        if ($request->filled('search')) {
            $query->where('name', 'like', '%'.$filters['search'].'%');
        }

        if ($request->filled('category')) {
            $query->whereHas('category', function ($categoryQuery) use ($filters) {
                $categoryQuery->where('name', 'like', '%'.$filters['category'].'%');
            });
        }

        if ($request->filled('status')) {
            $query->where('status', $filters['status']);
        }

        if ($request->filled('min_price')) {
            $query->where('price', '>=', $filters['min_price']);
        }

        if ($request->filled('max_price')) {
            $query->where('price', '<=', $filters['max_price']);
        }

        $sortBy = $filters['sort_by'] ?? 'created_at';
        $sortOrder = $filters['sort_order'] ?? 'desc';

        $products = $query->orderBy($sortBy, $sortOrder)
            ->paginate(15)
            ->withQueryString();

        return ProductResource::collection($products);
    }

    // Create product
    public function store(Request $request)
    {
        Gate::authorize('create', Product::class);

        $data = $request->validate([
            'category_id' => 'required|exists:categories,id',
            'name' => 'required|string|max:255',
            'sku' => 'required|string|max:255|unique:products,sku',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'stock' => 'nullable|integer|min:0',
            'status' => 'nullable|in:active,inactive',
            'image' => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        // vendor_id is always taken from the logged-in user.
        $data['vendor_id'] = $request->user()->id;

        // Upload image
        if ($request->hasFile('image')) {

            $path = $request->file('image')->store('products', 'public');

            // Store image path in database
            $data['image'] = $path;
        }

        $product = Product::create($data);

        return ProductResource::make($product->load('category'))
            ->additional(['message' => 'Product created successfully.'])
            ->response()
            ->setStatusCode(201);
    }

    // Get one product
    public function show(Request $request, Product $product)
    {
        Gate::authorize('view', $product);

        return ProductResource::make($product->load('category'));
    }

    // Update product
    public function update(Request $request, Product $product)
    {
        Gate::authorize('update', $product);

        $data = $request->validate([
            'category_id' => 'sometimes|exists:categories,id',
            'name' => 'sometimes|string|max:255',
            'sku' => ['sometimes', 'string', 'max:255', Rule::unique('products', 'sku')->ignore($product->id)],
            'description' => 'nullable|string',
            'price' => 'sometimes|numeric|min:0',
            'stock' => 'sometimes|integer|min:0',
            'status' => 'sometimes|in:active,inactive',
            'image' => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        if ($request->hasFile('image')) {
            if ($product->image) {
                Storage::disk('public')->delete($product->image);
            }

            $data['image'] = $request->file('image')->store('products', 'public');
        }

        $product->update($data);

        return ProductResource::make($product->fresh()->load('category'))
            ->additional(['message' => 'Product updated successfully.']);
    }

    // Delete product
    public function destroy(Request $request, Product $product)
    {
        Gate::authorize('delete', $product);

        $product->delete();

        return response()->json(['message' => 'Product deleted successfully.']);
    }
}
