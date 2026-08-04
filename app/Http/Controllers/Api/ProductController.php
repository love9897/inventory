<?php

namespace App\Http\Controllers\Api;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use App\Http\Controllers\Controller;

class ProductController extends Controller
{
    // Get products
    public function index(Request $request)
    {
        $user = $request->user();

        // Admin can see all products. Vendor can see only their own products.
        if ($user->role === 'admin') {
            $products = Product::with('category')->latest()->get();
        } else {
            $products = Product::where('vendor_id', $user->id)
                ->with('category')
                ->latest()
                ->get();
        }

        return response()->json($products);
    }

    // Create product
    public function store(Request $request)
    {
        $data = $request->validate([
            'category_id' => 'required|exists:categories,id',
            'name' => 'required|string|max:255',
            'sku' => 'required|string|max:255|unique:products,sku',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'stock' => 'nullable|integer|min:0',
            'status' => 'nullable|in:active,inactive',
            'image' => 'nullable|string|max:255',
        ]);

        // vendor_id is always taken from the logged-in user.
        $data['vendor_id'] = $request->user()->id;

        $product = Product::create($data);

        return response()->json([
            'message' => 'Product created successfully.',
            'product' => $product->load('category'),
        ], 201);
    }

    // Get one product
    public function show(Request $request, Product $product)
    {
        if (! $this->canManageProduct($request, $product)) {
            return response()->json(['message' => 'You cannot access this product.'], 403);
        }

        return response()->json($product->load('category'));
    }

    // Update product
    public function update(Request $request, Product $product)
    {
        if (! $this->canManageProduct($request, $product)) {
            return response()->json(['message' => 'You cannot update this product.'], 403);
        }

        $data = $request->validate([
            'category_id' => 'sometimes|exists:categories,id',
            'name' => 'sometimes|string|max:255',
            'sku' => ['sometimes', 'string', 'max:255', Rule::unique('products', 'sku')->ignore($product->id)],
            'description' => 'nullable|string',
            'price' => 'sometimes|numeric|min:0',
            'stock' => 'sometimes|integer|min:0',
            'status' => 'sometimes|in:active,inactive',
            'image' => 'nullable|string|max:255',
        ]);

        $product->update($data);

        return response()->json([
            'message' => 'Product updated successfully.',
            'product' => $product->fresh()->load('category'),
        ]);
    }

    // Delete product
    public function destroy(Request $request, Product $product)
    {
        if (! $this->canManageProduct($request, $product)) {
            return response()->json(['message' => 'You cannot delete this product.'], 403);
        }

        $product->delete();

        return response()->json(['message' => 'Product deleted successfully.']);
    }

    // Check whether the logged-in user owns this product or is an admin.
    private function canManageProduct(Request $request, Product $product)
    {
        $user = $request->user();

        return $user->role === 'admin' || $product->vendor_id === $user->id;
    }
}
