<?php

namespace App\Policies;

use App\Models\Product;
use App\Models\User;

class ProductPolicy
{
    // Logged-in admin and vendor can see the product list.
    public function viewAny(User $user): bool
    {
        return in_array($user->role, ['admin', 'vendor']);
    }

    // Admin can see every product. Vendor can see only their own product.
    public function view(User $user, Product $product): bool
    {
        return $this->isAdminOrOwner($user, $product);
    }

    // Only admin and vendor can add products.
    public function create(User $user): bool
    {
        return in_array($user->role, ['admin', 'vendor']);
    }

    // Admin can update every product. Vendor can update only their own product.
    public function update(User $user, Product $product): bool
    {
        return $this->isAdminOrOwner($user, $product);
    }

    // Admin can delete every product. Vendor can delete only their own product.
    public function delete(User $user, Product $product): bool
    {
        return $this->isAdminOrOwner($user, $product);
    }

    private function isAdminOrOwner(User $user, Product $product): bool
    {
        return $user->role === 'admin' || $product->vendor_id === $user->id;
    }
}
